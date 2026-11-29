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
# package admin.taghelpers

UpdateOrderHelper.jclass <- JR.newClass("UpdateOrderHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, request = NULL, entryId = NULL, orderId = NULL, userName = NULL, storeName = NULL, shipDate = NULL, orderDate = NULL, transDate = NULL, cancelDate = NULL, status = NULL, paymentMethod = NULL, name = NULL, type = NULL, expiration = NULL, number = NULL, encryption = NULL, billingName = NULL, billingStreet = NULL, billingCity = NULL, billingState = NULL, billingCode = NULL, billingCountry = NULL, shippingName = NULL, shippingStreet = NULL, shippingCity = NULL, shippingState = NULL, shippingCode = NULL, shippingCountry = NULL, shippingMethodName = NULL, subTotal = NULL, shippingCost = NULL, tax = NULL, total = NULL, special = NULL, userComment = NULL, userCancelComment = NULL, storeComment = NULL, storeCancelComment = NULL), FALSE)
UpdateOrderHelper.jclinitDone <- FALSE
UpdateOrderHelper.jclinit <- function() {
    if (!UpdateOrderHelper.jclinitDone) {
        UpdateOrderHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UpdateOrderHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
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
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UpdateOrderHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    UpdateOrderHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
UpdateOrderHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(UpdateOrderHelper.jclass); UpdateOrderHelper.jinit_2(this, jp1, jp2); this }

UpdateOrderHelper.jvm_getFormData_0 <- function(this) {
        this$entryId <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "ID"))
        this$orderId <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_ID())
        this$userName <- JR.send(this$request, "jm_getParameter_1", UserData.jstatic_USERNAME())
        this$storeName <- JR.send(this$request, "jm_getParameter_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        this$shipDate <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_SHIPPEDDATE())
        this$orderDate <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_ORDERDATE())
        this$transDate <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TRANSDATE())
        this$cancelDate <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_CANCELDATE())
        this$status <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_STATUS())
        this$paymentMethod <- JR.send(this$request, "jm_getParameter_1", PaymentData.jstatic_METHOD())
        this$name <- JR.send(this$request, "jm_getParameter_1", PaymentData.jstatic_NAME())
        this$type <- JR.send(this$request, "jm_getParameter_1", PaymentData.jstatic_TYPE())
        this$expiration <- JR.send(this$request, "jm_getParameter_1", PaymentData.jstatic_EXPIRATION())
        this$number <- JR.send(this$request, "jm_getParameter_1", PaymentData.jstatic_NUMBER())
        this$encryption <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "ENCRYPTION"))
        this$billingName <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_NAME())
        this$billingStreet <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_STREET())
        this$billingCity <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_CITY())
        this$billingState <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_STATE())
        this$billingCode <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_CODE())
        this$billingCountry <- JR.send(this$request, "jm_getParameter_1", BillingAddressData.jstatic_COUNTRY())
        this$shippingName <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_NAME())
        this$shippingStreet <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_STREET())
        this$shippingCity <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_CITY())
        this$shippingState <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_STATE())
        this$shippingCode <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_CODE())
        this$shippingCountry <- JR.send(this$request, "jm_getParameter_1", ShippingAddressData.jstatic_COUNTRY())
        this$shippingMethodName <- JR.send(this$request, "jm_getParameter_1", ShippingMethodData.jstatic_NAME())
        this$subTotal <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_SUBTOTAL())
        this$shippingCost <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_SHIPPINGCOST())
        this$tax <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TAX())
        this$total <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_TOTAL())
        this$special <- JR.send(this$request, "jm_getParameter_1", JR.get(EntryData.jm_getInstance_0(), "SPECIAL"))
        this$userComment <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_CUSTOMERCOMMENT())
        this$userCancelComment <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_CUSTOMERCANCELCOMMENT())
        this$storeComment <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_STORECOMMENT())
        this$storeCancelComment <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_STORECANCELCOMMENT())
}
JR.defineMethod(UpdateOrderHelper.jclass, "jm_getFormData_0", UpdateOrderHelper.jvm_getFormData_0)

UpdateOrderHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successful update"
            orderHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(orderHashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "ID"), this$entryId)
            JR.send(orderHashMap, "jm_put_2", OrderData.jstatic_ID(), this$orderId)
            JR.send(orderHashMap, "jm_put_2", UserData.jstatic_USERNAME(), this$userName)
            JR.send(orderHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPEDDATE(), this$shipDate)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_ORDERDATE(), this$orderDate)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_TRANSDATE(), this$transDate)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_CANCELDATE(), this$cancelDate)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_STATUS(), this$status)
            JR.send(orderHashMap, "jm_put_2", PaymentData.jstatic_METHOD(), this$paymentMethod)
            JR.send(orderHashMap, "jm_put_2", PaymentData.jstatic_NAME(), this$name)
            JR.send(orderHashMap, "jm_put_2", PaymentData.jstatic_TYPE(), this$type)
            JR.send(orderHashMap, "jm_put_2", PaymentData.jstatic_EXPIRATION(), this$expiration)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_NAME(), this$billingName)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_STREET(), this$billingStreet)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_CITY(), this$billingCity)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_STATE(), this$billingState)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_CODE(), this$billingCode)
            JR.send(orderHashMap, "jm_put_2", BillingAddressData.jstatic_COUNTRY(), this$billingCountry)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_NAME(), this$shippingName)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_STREET(), this$shippingStreet)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_CITY(), this$shippingCity)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_STATE(), this$shippingState)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_CODE(), this$shippingCode)
            JR.send(orderHashMap, "jm_put_2", ShippingAddressData.jstatic_COUNTRY(), this$shippingCountry)
            JR.send(orderHashMap, "jm_put_2", ShippingMethodData.jstatic_NAME(), this$shippingMethodName)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_SUBTOTAL(), this$subTotal)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPINGCOST(), this$shippingCost)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_TAX(), this$tax)
            JR.send(orderHashMap, "jm_put_2", OrderHistoryData.jstatic_TOTAL(), this$total)
            JR.send(orderHashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "SPECIAL"), this$special)
            JR.send(orderHashMap, "jm_put_2", OrderData.jstatic_CUSTOMERCOMMENT(), this$userComment)
            JR.send(orderHashMap, "jm_put_2", OrderData.jstatic_CUSTOMERCANCELCOMMENT(), this$userCancelComment)
            JR.send(orderHashMap, "jm_put_2", OrderData.jstatic_STORECOMMENT(), this$storeComment)
            JR.send(orderHashMap, "jm_put_2", OrderData.jstatic_STORECANCELCOMMENT(), this$storeCancelComment)
            JR.send(whereHashMap, "jm_put_2", OrderData.jstatic_ID(), this$orderId)
            JR.send(OrderHistoryEntityFactory.jm_getInstance_0(), "jm_update_2", whereHashMap, orderHashMap)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update order table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UpdateOrderHelper.jclass, "jm_update_0", UpdateOrderHelper.jvm_update_0)



