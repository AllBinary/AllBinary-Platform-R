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
# package org.allbinary.business.user.commerce.inventory.order

Order.jclass <- JR.newClass("Order", function() JObject.jclass, function() list(OrderInterface.jclass, Serializable.jclass),
    list(basket = NULL, paymentMethod = NULL, shippingType = NULL, storeName = NULL, special = NULL, id = NULL, userComment = NULL, userCancelComment = NULL, storeComment = NULL, storeCancelComment = NULL), FALSE)
Order.jclinitDone <- FALSE
Order.jclinit <- function() {
    if (!Order.jclinitDone) {
        Order.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Order.jfields <- function(this) {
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
}

Order.jinit_1 <- function(this, basket) {
    JObject.jinit_0(this)
    Order.jfields(this)
        this$basket <- basket
        this$id <- NULL
        this$shippingType <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(this)
}
Order.jnew_1 <- function(jp1) { this <- JR.newObject(Order.jclass); Order.jinit_1(this, jp1); this }

Order.jinit_6 <- function(this, storeName, basket, id, shippingType, special, paymentMethod) {
    JObject.jinit_0(this)
    Order.jfields(this)
        this$storeName <- storeName
        this$basket <- basket
        this$id <- id
        this$shippingType <- shippingType
        this$special <- special
        this$paymentMethod <- paymentMethod
    invisible(this)
}
Order.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(Order.jclass); Order.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

Order.jvm_isIdValid_0 <- function(this) {
        if (is.null(JR.send(this, "jm_getId_0")) || JR.compareTo(JR.send(this, "jm_getId_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) == 0 || JR.length(JR.send(this, "jm_getId_0")) > OrderHistoryData.jstatic_MAXIDLEN() || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", JR.send(this, "jm_getId_0"))) {
            return(FALSE)
        }
        return(TRUE)
}
JR.defineMethod(Order.jclass, "jm_isIdValid_0", Order.jvm_isIdValid_0)

Order.jvm_isValid_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(Order.jclass, "jm_isValid_0", Order.jvm_isValid_0)

Order.jvm_getIdValidationInfo_0 <- function(this) {
        EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        if (is.null(JR.send(this, "jm_getId_0")) || JR.compareTo(JR.send(this, "jm_getId_0"), EMPTY_STRING) == 0 || JR.length(JR.send(this, "jm_getId_0")) > OrderHistoryData.jstatic_MAXIDLEN() || !JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isNumber_1", JR.send(this, "jm_getId_0"))) {
            return(JR.concat(JR.str(JR.concat("Please enter a valid order Id < ", JR.str(OrderHistoryData.jstatic_MAXIDLEN()))), " digits in length.<br>"))
        }
        return(EMPTY_STRING)
}
JR.defineMethod(Order.jclass, "jm_getIdValidationInfo_0", Order.jvm_getIdValidationInfo_0)

Order.jvm_setShippingMethod_1 <- function(this, shippingType) {
        this$shippingType <- shippingType
}
JR.defineMethod(Order.jclass, "jm_setShippingMethod_1", Order.jvm_setShippingMethod_1)

Order.jvm_setPaymentMethod_1 <- function(this, value) {
        this$paymentMethod <- value
}
JR.defineMethod(Order.jclass, "jm_setPaymentMethod_1", Order.jvm_setPaymentMethod_1)

Order.jvm_setSpecial_1 <- function(this, special) {
        this$special <- special
}
JR.defineMethod(Order.jclass, "jm_setSpecial_1", Order.jvm_setSpecial_1)

Order.jvm_setId_1 <- function(this, value) {
        this$id <- value
}
JR.defineMethod(Order.jclass, "jm_setId_1", Order.jvm_setId_1)

Order.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(Order.jclass, "jm_setStoreName_1", Order.jvm_setStoreName_1)

Order.jvm_setUserComments_1 <- function(this, value) {
        this$userComment <- value
}
JR.defineMethod(Order.jclass, "jm_setUserComments_1", Order.jvm_setUserComments_1)

Order.jvm_setUserCancelComments_1 <- function(this, value) {
        this$userCancelComment <- value
}
JR.defineMethod(Order.jclass, "jm_setUserCancelComments_1", Order.jvm_setUserCancelComments_1)

Order.jvm_setStoreComments_1 <- function(this, value) {
        this$storeComment <- value
}
JR.defineMethod(Order.jclass, "jm_setStoreComments_1", Order.jvm_setStoreComments_1)

Order.jvm_setStoreCancelComments_1 <- function(this, value) {
        this$storeCancelComment <- value
}
JR.defineMethod(Order.jclass, "jm_setStoreCancelComments_1", Order.jvm_setStoreCancelComments_1)

Order.jvm_getBasket_0 <- function(this) {
        return(this$basket)
}
JR.defineMethod(Order.jclass, "jm_getBasket_0", Order.jvm_getBasket_0)

Order.jvm_getShippingMethod_0 <- function(this) {
        return(this$shippingType)
}
JR.defineMethod(Order.jclass, "jm_getShippingMethod_0", Order.jvm_getShippingMethod_0)

Order.jvm_getPaymentMethod_0 <- function(this) {
        return(this$paymentMethod)
}
JR.defineMethod(Order.jclass, "jm_getPaymentMethod_0", Order.jvm_getPaymentMethod_0)

Order.jvm_getSpecial_0 <- function(this) {
        return(this$special)
}
JR.defineMethod(Order.jclass, "jm_getSpecial_0", Order.jvm_getSpecial_0)

Order.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(Order.jclass, "jm_getId_0", Order.jvm_getId_0)

Order.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(Order.jclass, "jm_getStoreName_0", Order.jvm_getStoreName_0)

Order.jvm_getUserComments_0 <- function(this) {
        return(this$userComment)
}
JR.defineMethod(Order.jclass, "jm_getUserComments_0", Order.jvm_getUserComments_0)

Order.jvm_getUserCancelComments_0 <- function(this) {
        return(this$userCancelComment)
}
JR.defineMethod(Order.jclass, "jm_getUserCancelComments_0", Order.jvm_getUserCancelComments_0)

Order.jvm_getStoreComments_0 <- function(this) {
        return(this$storeComment)
}
JR.defineMethod(Order.jclass, "jm_getStoreComments_0", Order.jvm_getStoreComments_0)

Order.jvm_getStoreCancelComments_0 <- function(this) {
        return(this$storeCancelComment)
}
JR.defineMethod(Order.jclass, "jm_getStoreCancelComments_0", Order.jvm_getStoreCancelComments_0)

Order.jvm_reviewOrder_1 <- function(this, paymentMethod) {
        return("Create your own Order.reviewOrder")
}
JR.defineMethod(Order.jclass, "jm_reviewOrder_1", Order.jvm_reviewOrder_1)

Order.jvm_viewOrder_1 <- function(this, paymentMethod) {
        return("Create your own Order.viewOrder")
}
JR.defineMethod(Order.jclass, "jm_viewOrder_1", Order.jvm_viewOrder_1)

Order.jvm_emailOrder_3 <- function(this, userName, paymentMethod, storeFrontInterface) {
        return("Create your own Order.emailOrder")
}
JR.defineMethod(Order.jclass, "jm_emailOrder_3", Order.jvm_emailOrder_3)

Order.jvm_toHashMapOrder_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", PaymentData.jstatic_METHOD(), this$paymentMethod)
        JR.send(hashMap, "jm_put_2", ShippingMethodData.jstatic_NAME(), this$shippingType)
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
        JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "SPECIAL"), this$special)
        JR.send(hashMap, "jm_put_2", OrderData.jstatic_ID(), this$id)
        JR.send(hashMap, "jm_put_2", OrderData.jstatic_CUSTOMERCOMMENT(), this$userComment)
        JR.send(hashMap, "jm_put_2", OrderData.jstatic_CUSTOMERCANCELCOMMENT(), this$userCancelComment)
        JR.send(hashMap, "jm_put_2", OrderData.jstatic_STORECOMMENT(), this$storeComment)
        JR.send(hashMap, "jm_put_2", OrderData.jstatic_STORECANCELCOMMENT(), this$storeCancelComment)
        return(hashMap)
}
JR.defineMethod(Order.jclass, "jm_toHashMapOrder_0", Order.jvm_toHashMapOrder_0)

Order.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMapOrder_0")
        keySet <- JR.send(hashMap, "jm_keySet_0")
        keyArray <- JR.send(keySet, "jm_toArray_0")
        size <- JR.alength(keyArray)
        node <- JR.send(document, "jm_createElement_1", OrderData.jstatic_ORDER())
        {
            i <- 0
            while (i < size) {
            name <- JR.aget(keyArray, i)
            value <- JR.send(hashMap, "jm_get_1", name)
            value <- JR.send(StringUtil.jm_getInstance_0(), "jm_getNonNull_1", value)
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, name, value))
                i <- JR.i32(i + 1)
            }
        }
        return(node)
}
JR.defineMethod(Order.jclass, "jm_toXmlNode_1", Order.jvm_toXmlNode_1)



