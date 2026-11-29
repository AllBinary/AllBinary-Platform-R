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
# package org.allbinary.data.tables.user.commerce.inventory.order

OrderHistoryEntity.jclass <- JR.newClass("OrderHistoryEntity", function() AbSqlBean.jclass, function() list(OrderHistoryEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
OrderHistoryEntity.jclinitDone <- FALSE
OrderHistoryEntity.jclinit <- function() {
    if (!OrderHistoryEntity.jclinitDone) {
        OrderHistoryEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "orderhistory"
    invisible(NULL)
}

OrderHistoryEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, HistoryDbInitInfo.jnew_0())
        OrderHistoryEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
OrderHistoryEntity.jnew_0 <- function() { this <- JR.newObject(OrderHistoryEntity.jclass); OrderHistoryEntity.jinit_0(this); this }

OrderHistoryEntity.jvm_insert_2 <- function(this, userName, order) {
        vector <- BasicArrayListD.jnew_0()
        jcaught1 <- tryCatch({
            paymentInterface <- JR.send(PaymentEntity.jnew_0(), "jm_getDefault_1", userName)
            billingAddress <- JR.send(BillingAddressesEntity.jnew_1(userName), "jm_getDefault_0")
            shippingAddress <- JR.send(ShippingAddressesEntity.jnew_1(userName), "jm_getDefault_0")
            abeClientInformation <- ServiceClientInformationInterfaceFactory.jm_getInstance_0()
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(order, "jm_getStoreName_0"))
            shippingInterface <- JR.send(ShippingMethods.jnew_2(abeClientInformation, storeFrontInterface), "jm_getShippingInterface_1", JR.send(order, "jm_getShippingMethod_0"))
            shippingCost <- JR.send(shippingInterface, "jm_getCost_1", order)
            basketInterface <- JR.send(order, "jm_getBasket_0")
            subTotal <- JR.send(basketInterface, "jm_getSubTotal_0")
            taxRate <- JR.send(JR.send(TaxFactory.jm_getInstance_0(), "jm_getInstance_2", abeClientInformation, storeFrontInterface), "jm_getTaxRate_2", shippingAddress, storeFrontInterface)
            tax <- Money.jnew_0()
            total <- Money.jnew_0()
            JR.send(total, "jm_add_1", JR.toString(shippingCost))
            JR.send(total, "jm_add_1", JR.toString(subTotal))
            JR.send(tax, "jm_add_1", JR.toString(total))
            JR.send(tax, "jm_multiply_1", taxRate)
            JR.send(total, "jm_add_1", JR.toString(tax))
            empty <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            JR.send(vector, "jm_add_1", JR.send(OrderHistoryIdGenerator.jnew_0(), "jm_getNext_0"))
            ZERO <- JR.get(TableDataFactory.jm_getInstance_0(), "ZERO_STRING")
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getId_0"))
            JR.send(vector, "jm_add_1", userName)
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getStoreName_0"))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(vector, "jm_add_1", ZERO)
            JR.send(vector, "jm_add_1", time)
            JR.send(vector, "jm_add_1", ZERO)
            JR.send(vector, "jm_add_1", ZERO)
            JR.send(vector, "jm_add_1", OrderHistoryData.jstatic_PREPROCESSING())
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getPaymentMethod_0"))
            if (!is.null(paymentInterface)) {
                JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getName_0"))
                JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getType_0"))
                JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getExpiration_0"))
                random <- JR.send(Random.jnew_0(), "jm_nextInt_1", SuperCrypt.jstatic_KEYMAX())
                JR.send(vector, "jm_add_1", JR.send(SuperCrypt.jnew_1(random), "jm_encrypt_1", JR.send(paymentInterface, "jm_getNumber_0")))
                JR.send(vector, "jm_add_1", JR.toString(random))
            } else {
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", ZERO)
            }
            if (!is.null(billingAddress)) {
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getName_0"))
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getStreet_0"))
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getCity_0"))
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getState_0"))
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getCode_0"))
                JR.send(vector, "jm_add_1", JR.send(billingAddress, "jm_getCountry_0"))
            } else {
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
            }
            if (!is.null(shippingAddress)) {
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getName_0"))
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getStreet_0"))
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getCity_0"))
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getState_0"))
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getCode_0"))
                JR.send(vector, "jm_add_1", JR.send(shippingAddress, "jm_getCountry_0"))
            } else {
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
                JR.send(vector, "jm_add_1", empty)
            }
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getShippingMethod_0"))
            JR.send(vector, "jm_add_1", JR.toString(subTotal))
            JR.send(vector, "jm_add_1", JR.toString(shippingCost))
            JR.send(vector, "jm_add_1", JR.toString(tax))
            JR.send(vector, "jm_add_1", JR.toString(total))
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getSpecial_0"))
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getUserComments_0"))
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getUserCancelComments_0"))
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getStoreComments_0"))
            JR.send(vector, "jm_add_1", JR.send(order, "jm_getStoreCancelComments_0"))
            JR.send(this, "jm_insert_1", vector)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Command Failed: ", JR.str(vector)), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_insert_2", OrderHistoryEntity.jvm_insert_2)

OrderHistoryEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_insert_1", OrderHistoryEntity.jvm_insert_1)

OrderHistoryEntity.jvm_setStatus_2 <- function(this, orderId, status) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            updateHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(updateHashMap, "jm_put_2", OrderHistoryData.jstatic_STATUS(), status)
            if (JR.compareTo(status, OrderHistoryData.jstatic_CANCELLED()) == 0) {
                JR.send(updateHashMap, "jm_put_2", OrderHistoryData.jstatic_CANCELDATE(), time)
            } else if (JR.compareTo(status, OrderHistoryData.jstatic_SHIPPED()) == 0) {
                JR.send(updateHashMap, "jm_put_2", OrderHistoryData.jstatic_SHIPPEDDATE(), time)
            }
            JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_updateWhere_3", OrderData.jstatic_ID(), orderId, updateHashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "setStatus", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_setStatus_2", OrderHistoryEntity.jvm_setStatus_2)

OrderHistoryEntity.jvm_setPaymentMethod_2 <- function(this, orderId, paymentMethod) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            updateHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(updateHashMap, "jm_put_2", PaymentData.jstatic_METHOD(), paymentMethod)
            JR.send(updateHashMap, "jm_put_2", OrderHistoryData.jstatic_TRANSDATE(), time)
            JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_updateWhere_3", OrderData.jstatic_ID(), orderId, updateHashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "setPaymentMethod", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_setPaymentMethod_2", OrderHistoryEntity.jvm_setPaymentMethod_2)

OrderHistoryEntity.jvm_getStoreOrders_1 <- function(this, storeFrontInterface) {
        orderReviewVector <- BasicArrayListD.jnew_0()
        whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(whereHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), JR.send(storeFrontInterface, "jm_getName_0"))
        orderHashMapVector <- JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_getRows_1", whereHashMap)
        size <- JR.send(orderHashMapVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            orderReviewHashMap <- JR.send(orderHashMapVector, "jm_get_1", i)
            orderReview <- OrderHistory.jnew_2(Basket.jnew_0(), orderReviewHashMap)
            JR.send(orderReviewVector, "jm_add_1", orderReview)
                i <- JR.i32(i + 1)
            }
        }
        return(orderReviewVector)
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_getStoreOrders_1", OrderHistoryEntity.jvm_getStoreOrders_1)

OrderHistoryEntity.jvm_getOrders_1 <- function(this, userName) {
        orderReviewVector <- BasicArrayListD.jnew_0()
        whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(whereHashMap, "jm_put_2", UserData.jstatic_USERNAME(), userName)
        orderHashMapVector <- JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_getRows_1", whereHashMap)
        size <- JR.send(orderHashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            orderReviewHashMap <- JR.send(orderHashMapVector, "jm_get_1", index)
            orderReview <- OrderHistory.jnew_2(Basket.jnew_0(), orderReviewHashMap)
            JR.send(orderReviewVector, "jm_add_1", orderReview)
                index <- JR.i32(index + 1)
            }
        }
        return(orderReviewVector)
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_getOrders_1", OrderHistoryEntity.jvm_getOrders_1)

OrderHistoryEntity.jvm_getOrders_3 <- function(this, status, fromDate, toDate) {
        orderReviewVector <- BasicArrayListD.jnew_0()
        whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(whereHashMap, "jm_put_2", OrderHistoryData.jstatic_STATUS(), status)
        orderHashMapVector <- JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_getRowsWhereBetween_4", whereHashMap, OrderHistoryData.jstatic_ORDERDATE(), fromDate, toDate)
        size <- JR.send(orderHashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            orderReviewHashMap <- JR.send(orderHashMapVector, "jm_get_1", index)
            orderReview <- OrderHistory.jnew_2(Basket.jnew_0(), orderReviewHashMap)
            JR.send(orderReviewVector, "jm_add_1", orderReview)
                index <- JR.i32(index + 1)
            }
        }
        return(orderReviewVector)
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_getOrders_3", OrderHistoryEntity.jvm_getOrders_3)

OrderHistoryEntity.jvm_getOrders_2 <- function(this, fromDate, toDate) {
        orderReviewVector <- BasicArrayListD.jnew_0()
        orderHashMapVector <- JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_getRowsWhereBetween_3", OrderHistoryData.jstatic_ORDERDATE(), fromDate, toDate)
        size <- JR.send(orderHashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            orderReviewHashMap <- JR.send(orderHashMapVector, "jm_get_1", index)
            orderReview <- OrderHistory.jnew_2(Basket.jnew_0(), orderReviewHashMap)
            JR.send(orderReviewVector, "jm_add_1", orderReview)
                index <- JR.i32(index + 1)
            }
        }
        return(orderReviewVector)
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_getOrders_2", OrderHistoryEntity.jvm_getOrders_2)

OrderHistoryEntity.jvm_getOrder_1 <- function(this, id) {
        whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(whereHashMap, "jm_put_2", OrderData.jstatic_ID(), id)
        orderReviewHashMap <- JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_getRow_1", whereHashMap)
        if (!is.null(orderReviewHashMap)) {
            orderHistory <- OrderHistory.jnew_2(Basket.jnew_0(), orderReviewHashMap)
            return(orderHistory)
        } else {
            return(NULL)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_getOrder_1", OrderHistoryEntity.jvm_getOrder_1)

OrderHistoryEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- EntryData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "CREATE TABLE ")
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", " (")
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_ID())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", UserData.jstatic_USERNAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_SHIPPEDDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_ORDERDATE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_TRANSDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_CANCELDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_STATUS())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_METHOD())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_NAME())
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_TYPE())
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_EXPIRATION())
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_NUMBER())
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ENCRYPTION"))
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_NAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_STREET())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_CITY())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_STATE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_CODE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", BillingAddressData.jstatic_COUNTRY())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_NAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_STREET())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_CITY())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_STATE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_CODE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingAddressData.jstatic_COUNTRY())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingMethodData.jstatic_NAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_SUBTOTAL())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_SHIPPINGCOST())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_TAX())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_TOTAL())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "SPECIAL"))
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_CUSTOMERCOMMENT())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_CUSTOMERCANCELCOMMENT())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_STORECOMMENT())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_STORECANCELCOMMENT())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", "PRIMARY KEY(")
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID"))
        JR.send(stringBuffer, "jm_append_1", ") )")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_createTableStatement_0", OrderHistoryEntity.jvm_createTableStatement_0)

OrderHistoryEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_createTable_0", OrderHistoryEntity.jvm_createTable_0)

OrderHistoryEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(OrderHistoryEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_dropTable_0", OrderHistoryEntity.jvm_dropTable_0)

OrderHistoryEntity.jvm_update_2 <- function(this, whereHashMap, orderHashMap) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_updateWhere_2", whereHashMap, orderHashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryEntity.jclass, "jm_update_2", OrderHistoryEntity.jvm_update_2)



