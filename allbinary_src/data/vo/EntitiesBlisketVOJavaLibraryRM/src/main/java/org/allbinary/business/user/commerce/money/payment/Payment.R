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
# package org.allbinary.business.user.commerce.money.payment

Payment.jclass <- JR.newClass("Payment", function() JObject.jclass, function() list(PaymentInterface.jclass, DomNodeInterface.jclass),
    list(name = NULL, expiration = NULL, encryption = NULL, number = NULL, id = NULL, type = NULL, tenderType = NULL, transactionType = NULL, aba = NULL, account = NULL, accountType = NULL, authorizationCode = NULL, checkNumber = NULL, checkType = NULL, driversLicense = NULL, magneticInkCheckReader = NULL, isDefault = FALSE), FALSE)
Payment.jclinitDone <- FALSE
Payment.jclinit <- function() {
    if (!Payment.jclinitDone) {
        Payment.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Payment.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$isDefault <- FALSE
    invisible(NULL)
}

Payment.jinit_1 <- function(this, jp1) {
    invisible(this)
}
Payment.jnew_1 <- function(jp1) { this <- JR.newObject(Payment.jclass); Payment.jinit_1(this, jp1); this }

Payment.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Payment.jfields(this)
    invisible(this)
}
Payment.jnew_0 <- function() { this <- JR.newObject(Payment.jclass); Payment.jinit_0(this); this }

Payment.jvm_isValid_0 <- function(this) {
        stringUtil <- StringUtil.jm_getInstance_0()
        aFalse <- FALSE
        if (is.null(this$name) || JR.compareTo(this$name, JR.get(stringUtil, "EMPTY_STRING")) == 0) {
            return(aFalse)
        }
        if (is.null(this$type) || JR.compareTo(this$type, JR.get(stringUtil, "EMPTY_STRING")) == 0) {
            return(aFalse)
        }
        if (is.null(this$expiration) || JR.compareTo(this$expiration, JR.get(stringUtil, "EMPTY_STRING")) == 0) {
            return(aFalse)
        }
        if (is.null(this$number) || JR.compareTo(this$number, JR.get(stringUtil, "EMPTY_STRING")) == 0) {
            return(aFalse)
        }
        if (JR.length(this$number) > CreditCardType.jstatic_MAXLEN()) {
            return(aFalse)
        }
        return(TRUE)
}
JR.defineMethod(Payment.jclass, "jm_isValid_0", Payment.jvm_isValid_0)

Payment.jvm_setTenderType_1 <- function(this, value) {
        this$tenderType <- value
}
JR.defineMethod(Payment.jclass, "jm_setTenderType_1", Payment.jvm_setTenderType_1)

Payment.jvm_setTransactionType_1 <- function(this, value) {
        this$transactionType <- value
}
JR.defineMethod(Payment.jclass, "jm_setTransactionType_1", Payment.jvm_setTransactionType_1)

Payment.jvm_setAuthorizationCode_1 <- function(this, value) {
        this$authorizationCode <- value
}
JR.defineMethod(Payment.jclass, "jm_setAuthorizationCode_1", Payment.jvm_setAuthorizationCode_1)

Payment.jvm_setCheckType_1 <- function(this, value) {
        this$checkType <- value
}
JR.defineMethod(Payment.jclass, "jm_setCheckType_1", Payment.jvm_setCheckType_1)

Payment.jvm_setCheckNumber_1 <- function(this, value) {
        this$checkNumber <- value
}
JR.defineMethod(Payment.jclass, "jm_setCheckNumber_1", Payment.jvm_setCheckNumber_1)

Payment.jvm_setDriversLicense_1 <- function(this, value) {
        this$driversLicense <- value
}
JR.defineMethod(Payment.jclass, "jm_setDriversLicense_1", Payment.jvm_setDriversLicense_1)

Payment.jvm_setMagneticInkCheckReader_1 <- function(this, value) {
        this$magneticInkCheckReader <- value
}
JR.defineMethod(Payment.jclass, "jm_setMagneticInkCheckReader_1", Payment.jvm_setMagneticInkCheckReader_1)

Payment.jvm_setAba_1 <- function(this, value) {
        this$aba <- value
}
JR.defineMethod(Payment.jclass, "jm_setAba_1", Payment.jvm_setAba_1)

Payment.jvm_setAccountType_1 <- function(this, value) {
        this$accountType <- value
}
JR.defineMethod(Payment.jclass, "jm_setAccountType_1", Payment.jvm_setAccountType_1)

Payment.jvm_setName_1 <- function(this, value) {
        this$name <- value
}
JR.defineMethod(Payment.jclass, "jm_setName_1", Payment.jvm_setName_1)

Payment.jvm_setType_1 <- function(this, value) {
        this$type <- value
}
JR.defineMethod(Payment.jclass, "jm_setType_1", Payment.jvm_setType_1)

Payment.jvm_setExpiration_1 <- function(this, value) {
        this$expiration <- value
}
JR.defineMethod(Payment.jclass, "jm_setExpiration_1", Payment.jvm_setExpiration_1)

Payment.jvm_setNumber_1 <- function(this, value) {
        this$number <- value
}
JR.defineMethod(Payment.jclass, "jm_setNumber_1", Payment.jvm_setNumber_1)

Payment.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(Payment.jclass, "jm_getId_0", Payment.jvm_getId_0)

Payment.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(Payment.jclass, "jm_getName_0", Payment.jvm_getName_0)

Payment.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(Payment.jclass, "jm_getType_0", Payment.jvm_getType_0)

Payment.jvm_getExpiration_0 <- function(this) {
        return(this$expiration)
}
JR.defineMethod(Payment.jclass, "jm_getExpiration_0", Payment.jvm_getExpiration_0)

Payment.jvm_getEncryption_0 <- function(this) {
        return(this$encryption)
}
JR.defineMethod(Payment.jclass, "jm_getEncryption_0", Payment.jvm_getEncryption_0)

Payment.jvm_getNumber_0 <- function(this) {
        return(this$number)
}
JR.defineMethod(Payment.jclass, "jm_getNumber_0", Payment.jvm_getNumber_0)

Payment.jvm_getTenderType_0 <- function(this) {
        return(this$tenderType)
}
JR.defineMethod(Payment.jclass, "jm_getTenderType_0", Payment.jvm_getTenderType_0)

Payment.jvm_getTransactionType_0 <- function(this) {
        return(this$transactionType)
}
JR.defineMethod(Payment.jclass, "jm_getTransactionType_0", Payment.jvm_getTransactionType_0)

Payment.jvm_getAba_0 <- function(this) {
        return(this$aba)
}
JR.defineMethod(Payment.jclass, "jm_getAba_0", Payment.jvm_getAba_0)

Payment.jvm_getAccount_0 <- function(this) {
        return(this$account)
}
JR.defineMethod(Payment.jclass, "jm_getAccount_0", Payment.jvm_getAccount_0)

Payment.jvm_getAccountType_0 <- function(this) {
        return(this$accountType)
}
JR.defineMethod(Payment.jclass, "jm_getAccountType_0", Payment.jvm_getAccountType_0)

Payment.jvm_getAuthorizationCode_0 <- function(this) {
        return(this$authorizationCode)
}
JR.defineMethod(Payment.jclass, "jm_getAuthorizationCode_0", Payment.jvm_getAuthorizationCode_0)

Payment.jvm_getCheckNumber_0 <- function(this) {
        return(this$checkNumber)
}
JR.defineMethod(Payment.jclass, "jm_getCheckNumber_0", Payment.jvm_getCheckNumber_0)

Payment.jvm_getCheckType_0 <- function(this) {
        return(this$checkType)
}
JR.defineMethod(Payment.jclass, "jm_getCheckType_0", Payment.jvm_getCheckType_0)

Payment.jvm_getDriversLicense_0 <- function(this) {
        return(this$driversLicense)
}
JR.defineMethod(Payment.jclass, "jm_getDriversLicense_0", Payment.jvm_getDriversLicense_0)

Payment.jvm_getMagneticInkCheckReader_0 <- function(this) {
        return(this$magneticInkCheckReader)
}
JR.defineMethod(Payment.jclass, "jm_getMagneticInkCheckReader_0", Payment.jvm_getMagneticInkCheckReader_0)

Payment.jvm_getLastFour_0 <- function(this) {
        if (JR.length(this$number) > PaymentData.jstatic_MIN() && JR.length(this$number) <= PaymentData.jstatic_MAX()) {
            return(JR.substring(this$number, JR.i32(JR.length(this$number) - 4)))
        } else {
            return("Invalid #")
        }
}
JR.defineMethod(Payment.jclass, "jm_getLastFour_0", Payment.jvm_getLastFour_0)

Payment.jvm_isDefault_0 <- function(this) {
        return(this$isDefault)
}
JR.defineMethod(Payment.jclass, "jm_isDefault_0", Payment.jvm_isDefault_0)

Payment.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_NAME(), this$name)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_TYPE(), this$type)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_EXPIRATION(), this$expiration)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_NUMBER(), JR.send(this, "jm_getLastFour_0"))
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_TENDERTYPE(), this$tenderType)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_TRANSACTIONTYPE(), this$transactionType)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_ABA(), this$aba)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_ACCOUNT(), this$account)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_ACCOUNTTYPE(), this$accountType)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_AUTHORIZATIONCODE(), this$authorizationCode)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_CHECKNUMBER(), this$checkNumber)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_DRIVERSLICENSE(), this$driversLicense)
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_MAGNETICINKCHECKREADER(), this$magneticInkCheckReader)
        if (this$isDefault) {
            JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.get(EntryData.jm_getInstance_0(), "DEFAULT"))
        } else {
            JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
        return(hashMap)
}
JR.defineMethod(Payment.jclass, "jm_toHashMap_0", Payment.jvm_toHashMap_0)

Payment.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, PaymentData.jstatic_PAYMENT(), hashMap)
        return(node)
}
JR.defineMethod(Payment.jclass, "jm_toXmlNode_1", Payment.jvm_toXmlNode_1)

Payment.jvm_toXmlDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Payment.jclass, "jm_toXmlDoc_0", Payment.jvm_toXmlDoc_0)

Payment.jvm_view_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Payment.jclass, "jm_view_0", Payment.jvm_view_0)

Payment.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Payment.jclass, "jm_toValidationInfoDoc_0", Payment.jvm_toValidationInfoDoc_0)

Payment.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(Payment.jclass, "jm_toValidationInfoNode_1", Payment.jvm_toValidationInfoNode_1)

Payment.jvm_validationInfo_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(Payment.jclass, "jm_validationInfo_0", Payment.jvm_validationInfo_0)



