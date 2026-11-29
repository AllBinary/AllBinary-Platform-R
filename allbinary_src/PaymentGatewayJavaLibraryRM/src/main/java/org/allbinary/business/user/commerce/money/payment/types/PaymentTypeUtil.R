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
# package org.allbinary.business.user.commerce.money.payment.types

PaymentTypeUtil.jclass <- JR.newClass("PaymentTypeUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, PAYMENTGATEWAYFILEPATHSTRING = NULL, SHIPPINGMETHODSFILENAME = NULL, defaultName = NULL, paymentTypeVector = NULL), FALSE)
PaymentTypeUtil.jcell_instance <- NULL
PaymentTypeUtil.jclinitDone <- FALSE
PaymentTypeUtil.jclinit <- function() {
    if (!PaymentTypeUtil.jclinitDone) {
        PaymentTypeUtil.jclinitDone <<- TRUE
        PaymentTypeUtil.jcell_instance <<- PaymentTypeUtil.jnew_0()
        (function() {
        invisible(NULL)
        })()
    }
    invisible(NULL)
}
PaymentTypeUtil.jstatic_instance <- function() { PaymentTypeUtil.jclinit(); PaymentTypeUtil.jcell_instance }
PaymentTypeUtil.jsetstatic_instance <- function(jvalue) { PaymentTypeUtil.jclinit(); PaymentTypeUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentTypeUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$SHIPPINGMETHODSFILENAME <- "paymentGatewayTypes.xml"
    this$defaultName <- NULL
    this$paymentTypeVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

PaymentTypeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTypeUtil.jfields(this)
        stringBuffer <- StringMaker.jnew_0()
        sep <- JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "generic")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "user")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "commerce")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "money")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "payment")
        JR.send(stringBuffer, "jm_append_1", sep)
        JR.send(stringBuffer, "jm_append_1", "gateway")
        JR.send(stringBuffer, "jm_append_1", sep)
        this$PAYMENTGATEWAYFILEPATHSTRING <- JR.toString(stringBuffer)
    invisible(this)
}
PaymentTypeUtil.jnew_0 <- function() { this <- JR.newObject(PaymentTypeUtil.jclass); PaymentTypeUtil.jinit_0(this); this }

PaymentTypeUtil.jm_getInstance_0 <- function() {
        return(PaymentTypeUtil.jstatic_instance())
}

PaymentTypeUtil.jvm_add_1 <- function(this, paymentType) {
        JR.send(this$paymentTypeVector, "jm_add_1", paymentType)
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_add_1", PaymentTypeUtil.jvm_add_1)

PaymentTypeUtil.jvm_get_1 <- function(this, paymentTypeString) {
        size <- JR.send(this$paymentTypeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            paymentType <- JR.send(this$paymentTypeVector, "jm_get_1", i)
            if (JR.send(JR.send(JR.send(paymentType, "jm_getBasicPaymentType_0"), "jm_getName_0"), "jm_compareTo_1", paymentTypeString) == 0) {
                return(paymentType)
            }
                i <- JR.i32(i + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.concat("Unknown PaymentType: ", JR.str(paymentTypeString))))
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_get_1", PaymentTypeUtil.jvm_get_1)

PaymentTypeUtil.jvm_initDefault_1 <- function(this, storeName) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("initDefault Payment: ", JR.str(this$defaultName)), this, "initDefault")
        }
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$defaultName)) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", URLGLOBALS.jm_getMainPath_0())
            JR.send(stringBuffer, "jm_append_1", JR.get(FREEBLISKET_PATH_GLOBALS.jm_getInstance_0(), "XSLPATH"))
            JR.send(stringBuffer, "jm_append_1", storeName)
            JR.send(stringBuffer, "jm_append_1", JR.get(AbPathData.jm_getInstance_0(), "SEPARATOR"))
            JR.send(stringBuffer, "jm_append_1", this$PAYMENTGATEWAYFILEPATHSTRING)
            abPath <- AbPath.jnew_2(JR.toString(stringBuffer), this$SHIPPINGMETHODSFILENAME)
            data <- JR.send(CryptFileReader.jnew_2(JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "UNCRYPTED_EXTENSION"), JR.get(TransformInfoObjectConfigData.jm_getInstance_0(), "ENCRYPTED_EXTENSION")), "jm_get_1", abPath)
            document <- DomDocumentHelper.jm_create_1(data)
            nodeList <- JR.send(document, "jm_getElementsByTagName_1", PaymentGatewaysData.jstatic_NAME())
            {
                index <- 0
                while (index < JR.send(nodeList, "jm_getLength_0")) {
                node <- JR.send(nodeList, "jm_item_1", index)
                defaultPaymentGatewayNode <- DomSearchHelper.jm_getNode_2(JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.send(node, "jm_getChildNodes_0"))
                defaultPaymentGatewayNodeValue <- DomNodeHelper.jm_getTextNodeValue_1(defaultPaymentGatewayNode)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("DefaultPaymentGatewayNodeValue: ", JR.str(defaultPaymentGatewayNodeValue)), this, "initDefault")
                }
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", defaultPaymentGatewayNodeValue)) {
                    this$defaultName <- defaultPaymentGatewayNodeValue
                }
                    index <- JR.i32(index + 1)
                }
            }
        }
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_initDefault_1", PaymentTypeUtil.jvm_initDefault_1)

PaymentTypeUtil.jvm_getDefault_1 <- function(this, storeName) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "getDefault")
        }
        JR.send(this, "jm_initDefault_1", storeName)
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", this$defaultName)) {
            return(JR.send(this, "jm_get_1", this$defaultName))
        }
        JR.throw(Exception.jnew_1(JR.concat("No Default: ", JR.str(this$defaultName))))
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_getDefault_1", PaymentTypeUtil.jvm_getDefault_1)

PaymentTypeUtil.jvm_isContain_1 <- function(this, paymentType) {
        return(JR.send(this$paymentTypeVector, "jm_contains_1", paymentType))
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_isContain_1", PaymentTypeUtil.jvm_isContain_1)

PaymentTypeUtil.jvm_difference_1 <- function(this, a_PaymentTypeVector) {
        diff <- BasicArrayListD.jnew_0()
        size <- JR.send(this$paymentTypeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            paymentType <- JR.send(this$paymentTypeVector, "jm_get_1", i)
            if (!JR.send(a_PaymentTypeVector, "jm_contains_1", paymentType)) {
                JR.send(diff, "jm_add_1", paymentType)
            }
                i <- JR.i32(i + 1)
            }
        }
        return(diff)
}
JR.defineMethod(PaymentTypeUtil.jclass, "jm_difference_1", PaymentTypeUtil.jvm_difference_1)



