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

AddTaxValidationView.jclass <- JR.newClass("AddTaxValidationView", function() ShippingAddressView.jclass, function() list(ValidationComponentInterface.jclass),
    list(logUtil = NULL), FALSE)
AddTaxValidationView.jclinitDone <- FALSE
AddTaxValidationView.jclinit <- function() {
    if (!AddTaxValidationView.jclinitDone) {
        AddTaxValidationView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AddTaxValidationView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AddTaxValidationView.jinit_1 <- function(this, transformInfoInterface) {
        ShippingAddressView.jinit_1(this, transformInfoInterface)
        AddTaxValidationView.jfields(this)
    invisible(this)
}
AddTaxValidationView.jnew_1 <- function(jp1) { this <- JR.newObject(AddTaxValidationView.jclass); AddTaxValidationView.jinit_1(this, jp1); this }

AddTaxValidationView.jvm_isValid_0 <- function(this) {
        jcaught1 <- tryCatch({
            this$streetAddress <- StreetAddress.jnew_1(JR.send(this, "jm_getRequest_0"))
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
            taxInterface <- JR.send(TaxFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, storeFrontInterface)
            if (is.null(taxInterface)) {
                return(FALSE)
            }
            if (JR.same(JR.send(taxInterface, "jm_isValid_2", this$streetAddress, storeFrontInterface), FALSE)) {
                return(FALSE)
            }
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
                    return(FALSE)
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to validate", this, JR.get(this$commonStrings, "IS_VALID"), e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddTaxValidationView.jclass, "jm_isValid_0", AddTaxValidationView.jvm_isValid_0)

AddTaxValidationView.jvm_validationInfo_0 <- function(this) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
            taxInterface <- JR.send(TaxFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, storeFrontInterface)
            if (is.null(taxInterface)) {
                JR.send(stringBuffer, "jm_append_1", "Unable to Load Tax Component<br/>")
            } else {
                if (JR.same(JR.send(taxInterface, "jm_isValid_2", this$streetAddress, storeFrontInterface), FALSE)) {
                    JR.send(stringBuffer, "jm_append_1", "Unable to validate address with Tax Component<br/>")
                }
            }
            billingAddressesEntity <- ShippingAddressesEntity.jnew_1(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
            streetAddressList <- JR.send(billingAddressesEntity, "jm_get_0")
            size <- JR.send(streetAddressList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                aStreetAddress <- JR.send(streetAddressList, "jm_get_1", index)
                if (JR.send(JR.send(aStreetAddress, "jm_getName_0"), "jm_compareTo_1", ShippingAddressData.jstatic_TAX()) == 0) {
                    JR.send(stringBuffer, "jm_append_1", "Not a valid tax location<br/>")
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(JR.toString(stringBuffer))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Failed to create validateInfo", this, "validationInfo()", e)
            }
            return("Error Creating ValidationInfo")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AddTaxValidationView.jclass, "jm_validationInfo_0", AddTaxValidationView.jvm_validationInfo_0)

AddTaxValidationView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AddTaxValidationView.jclass, "jm_toValidationInfoDoc_0", AddTaxValidationView.jvm_toValidationInfoDoc_0)

AddTaxValidationView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(AddTaxValidationView.jclass, "jm_toValidationInfoNode_1", AddTaxValidationView.jvm_toValidationInfoNode_1)

AddTaxValidationView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(AddTaxValidationView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(AddTaxValidationView.jclass, "jm_getTransformInfoInterface_0", AddTaxValidationView.jvm_getTransformInfoInterface_0)



