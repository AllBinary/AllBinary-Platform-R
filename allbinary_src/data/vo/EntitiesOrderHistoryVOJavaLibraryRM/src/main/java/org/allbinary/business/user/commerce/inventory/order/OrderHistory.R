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

OrderHistory.jclass <- JR.newClass("OrderHistory", function() Order.jclass, function() list(OrderHistoryInterface.jclass),
    list(userName = NULL, shippingAddress = NULL, billingAddress = NULL, payment = NULL, shipDate = NULL, orderDate = NULL, transDate = NULL, cancelDate = NULL, status = NULL, subTotal = NULL, shippingCost = NULL, taxes = NULL, total = NULL), FALSE)
OrderHistory.jclinitDone <- FALSE
OrderHistory.jclinit <- function() {
    if (!OrderHistory.jclinitDone) {
        OrderHistory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistory.jfields <- function(this) {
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
}

OrderHistory.jinit_1 <- function(this, basketInterface) {
        Order.jinit_1(this, basketInterface)
        OrderHistory.jfields(this)
    invisible(this)
}
OrderHistory.jnew_1 <- function(jp1) { this <- JR.newObject(OrderHistory.jclass); OrderHistory.jinit_1(this, jp1); this }

OrderHistory.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
OrderHistory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OrderHistory.jclass); OrderHistory.jinit_2(this, jp1, jp2); this }

OrderHistory.jvm_setUserName_1 <- function(this, value) {
        this$userName <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setUserName_1", OrderHistory.jvm_setUserName_1)

OrderHistory.jvm_setDefaultShippingAddress_1 <- function(this, shippingAddress) {
        this$shippingAddress <- shippingAddress
}
JR.defineMethod(OrderHistory.jclass, "jm_setDefaultShippingAddress_1", OrderHistory.jvm_setDefaultShippingAddress_1)

OrderHistory.jvm_setBillingAddress_1 <- function(this, billingAddress) {
        this$billingAddress <- billingAddress
}
JR.defineMethod(OrderHistory.jclass, "jm_setBillingAddress_1", OrderHistory.jvm_setBillingAddress_1)

OrderHistory.jvm_setPaymentInfo_1 <- function(this, payment) {
        this$payment <- payment
}
JR.defineMethod(OrderHistory.jclass, "jm_setPaymentInfo_1", OrderHistory.jvm_setPaymentInfo_1)

OrderHistory.jvm_setShipDate_1 <- function(this, value) {
        this$shipDate <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setShipDate_1", OrderHistory.jvm_setShipDate_1)

OrderHistory.jvm_setOrderDate_1 <- function(this, value) {
        this$orderDate <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setOrderDate_1", OrderHistory.jvm_setOrderDate_1)

OrderHistory.jvm_setTransDate_1 <- function(this, value) {
        this$transDate <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setTransDate_1", OrderHistory.jvm_setTransDate_1)

OrderHistory.jvm_setCancelDate_1 <- function(this, value) {
        this$cancelDate <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setCancelDate_1", OrderHistory.jvm_setCancelDate_1)

OrderHistory.jvm_setStatus_1 <- function(this, value) {
        this$status <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setStatus_1", OrderHistory.jvm_setStatus_1)

OrderHistory.jvm_setSubTotal_1 <- function(this, value) {
        this$subTotal <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setSubTotal_1", OrderHistory.jvm_setSubTotal_1)

OrderHistory.jvm_setShippingCost_1 <- function(this, value) {
        this$shippingCost <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setShippingCost_1", OrderHistory.jvm_setShippingCost_1)

OrderHistory.jvm_setTaxes_1 <- function(this, value) {
        this$taxes <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setTaxes_1", OrderHistory.jvm_setTaxes_1)

OrderHistory.jvm_setTotal_1 <- function(this, value) {
        this$total <- value
}
JR.defineMethod(OrderHistory.jclass, "jm_setTotal_1", OrderHistory.jvm_setTotal_1)

OrderHistory.jvm_getUserName_0 <- function(this) {
        return(this$userName)
}
JR.defineMethod(OrderHistory.jclass, "jm_getUserName_0", OrderHistory.jvm_getUserName_0)

OrderHistory.jvm_getShippingAddress_0 <- function(this) {
        return(this$shippingAddress)
}
JR.defineMethod(OrderHistory.jclass, "jm_getShippingAddress_0", OrderHistory.jvm_getShippingAddress_0)

OrderHistory.jvm_getBillingAddress_0 <- function(this) {
        return(this$billingAddress)
}
JR.defineMethod(OrderHistory.jclass, "jm_getBillingAddress_0", OrderHistory.jvm_getBillingAddress_0)

OrderHistory.jvm_getPaymentInfo_0 <- function(this) {
        return(this$payment)
}
JR.defineMethod(OrderHistory.jclass, "jm_getPaymentInfo_0", OrderHistory.jvm_getPaymentInfo_0)

OrderHistory.jvm_getShipDate_0 <- function(this) {
        return(this$shipDate)
}
JR.defineMethod(OrderHistory.jclass, "jm_getShipDate_0", OrderHistory.jvm_getShipDate_0)

OrderHistory.jvm_getOrderDate_0 <- function(this) {
        return(this$orderDate)
}
JR.defineMethod(OrderHistory.jclass, "jm_getOrderDate_0", OrderHistory.jvm_getOrderDate_0)

OrderHistory.jvm_getTransDate_0 <- function(this) {
        return(this$transDate)
}
JR.defineMethod(OrderHistory.jclass, "jm_getTransDate_0", OrderHistory.jvm_getTransDate_0)

OrderHistory.jvm_getCancelDate_0 <- function(this) {
        return(this$cancelDate)
}
JR.defineMethod(OrderHistory.jclass, "jm_getCancelDate_0", OrderHistory.jvm_getCancelDate_0)

OrderHistory.jvm_getStatus_0 <- function(this) {
        return(this$status)
}
JR.defineMethod(OrderHistory.jclass, "jm_getStatus_0", OrderHistory.jvm_getStatus_0)

OrderHistory.jvm_getSubTotal_0 <- function(this) {
        return(this$subTotal)
}
JR.defineMethod(OrderHistory.jclass, "jm_getSubTotal_0", OrderHistory.jvm_getSubTotal_0)

OrderHistory.jvm_getShippingCost_0 <- function(this) {
        return(this$shippingCost)
}
JR.defineMethod(OrderHistory.jclass, "jm_getShippingCost_0", OrderHistory.jvm_getShippingCost_0)

OrderHistory.jvm_getTaxes_0 <- function(this) {
        return(this$taxes)
}
JR.defineMethod(OrderHistory.jclass, "jm_getTaxes_0", OrderHistory.jvm_getTaxes_0)

OrderHistory.jvm_getTotal_0 <- function(this) {
        return(this$total)
}
JR.defineMethod(OrderHistory.jclass, "jm_getTotal_0", OrderHistory.jvm_getTotal_0)

OrderHistory.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_ORDERDATE(), this$orderDate)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPEDDATE(), this$shipDate)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_TRANSDATE(), this$transDate)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_CANCELDATE(), this$cancelDate)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_ORDERDATEFORMATTED(), JR.toString(Date.jnew_1(JR.send(this$orderDate, "jm_longValue_0"))))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED(), JR.toString(Date.jnew_1(JR.send(this$shipDate, "jm_longValue_0"))))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_TRANSDATEFORMATTED(), JR.toString(Date.jnew_1(JR.send(this$transDate, "jm_longValue_0"))))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_CANCELDATEFORMATTED(), JR.toString(Date.jnew_1(JR.send(this$cancelDate, "jm_longValue_0"))))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_STATUS(), this$status)
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_SUBTOTAL(), JR.toString(this$subTotal))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_TOTAL(), JR.toString(this$total))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPINGCOST(), JR.toString(this$shippingCost))
        JR.send(hashMap, "jm_put_2", OrderHistoryData.jstatic_TAX(), JR.toString(this$taxes))
        return(hashMap)
}
JR.defineMethod(OrderHistory.jclass, "jm_toHashMap_0", OrderHistory.jvm_toHashMap_0)

OrderHistory.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this, "jm_toHashMap_0")
        keySet <- JR.send(hashMap, "jm_keySet_0")
        keyArray <- JR.send(keySet, "jm_toArray_0")
        size <- JR.alength(keyArray)
        node <- JR.send(document, "jm_createElement_1", OrderHistoryData.jstatic_ORDERHISTORY())
        JR.send(node, "jm_appendChild_1", JR.sendSuper(OrderHistory.jclass, this, "jm_toXmlNode_1", document))
        billingAddressNode <- JR.send(document, "jm_createElement_1", BillingAddressData.jstatic_BILLINGADDRESS())
        JR.send(billingAddressNode, "jm_appendChild_1", JR.send(this$billingAddress, "jm_toXmlNode_1", document))
        shippingAddressNode <- JR.send(document, "jm_createElement_1", ShippingAddressData.jstatic_SHIPPINGADDRESS())
        JR.send(shippingAddressNode, "jm_appendChild_1", JR.send(this$shippingAddress, "jm_toXmlNode_1", document))
        JR.send(node, "jm_appendChild_1", billingAddressNode)
        JR.send(node, "jm_appendChild_1", shippingAddressNode)
        JR.send(node, "jm_appendChild_1", JR.send(this$payment, "jm_toXmlNode_1", document))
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
JR.defineMethod(OrderHistory.jclass, "jm_toXmlNode_1", OrderHistory.jvm_toXmlNode_1)

OrderHistory.jvm_getPaymentMethod_0 <- function(this) {
        return(JR.sendSuper(OrderHistory.jclass, this, "jm_getPaymentMethod_0"))
}
JR.defineMethod(OrderHistory.jclass, "jm_getPaymentMethod_0", OrderHistory.jvm_getPaymentMethod_0)



