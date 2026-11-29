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

OrderItemsEntity.jclass <- JR.newClass("OrderItemsEntity", function() AbSqlBean.jclass, function() list(OrderItemsEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
OrderItemsEntity.jclinitDone <- FALSE
OrderItemsEntity.jclinit <- function() {
    if (!OrderItemsEntity.jclinitDone) {
        OrderItemsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderItemsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "orderitems"
    invisible(NULL)
}

OrderItemsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, HistoryDbInitInfo.jnew_0())
        OrderItemsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
OrderItemsEntity.jnew_0 <- function() { this <- JR.newObject(OrderItemsEntity.jclass); OrderItemsEntity.jinit_0(this); this }

OrderItemsEntity.jvm_insert_2 <- function(this, userName, order) {
        vector <- BasicArrayListD.jnew_0()
        jcaught1 <- tryCatch({
            basket <- JR.send(order, "jm_getBasket_0")
            items <- JR.send(basket, "jm_getIds_0")
            ZERO_STRING <- JR.get(TableDataFactory.jm_getInstance_0(), "ZERO_STRING")
            EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            inventoryEntity <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            itemsArray <- JR.send(items, "jm_toArray_0")
            itemsSize <- JR.alength(itemsArray)
            {
                i <- 0
                while (i < itemsSize) {
                item <- JR.aget(itemsArray, i)
                itemInterface <- JR.send(inventoryEntity, "jm_getItem_1", item)
                vector <- BasicArrayListD.jnew_0()
                JR.send(vector, "jm_add_1", JR.send(OrderItemIdGenerator.jnew_0(), "jm_getNext_0"))
                JR.send(vector, "jm_add_1", JR.send(order, "jm_getId_0"))
                JR.send(vector, "jm_add_1", JR.get(TableDataFactory.jm_getInstance_0(), "INTEGER_MAX_VALUE_STRING"))
                JR.send(vector, "jm_add_1", userName)
                JR.send(vector, "jm_add_1", JR.send(order, "jm_getStoreName_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getId_0"))
                JR.send(vector, "jm_add_1", JR.toString(JR.send(basket, "jm_getNumberOf_1", item)))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getNewOrUsed_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getSummary_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getDistributor_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getIdUsedByDistributor_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getProducedBy_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getProductionDate_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getStartProductionDate_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getDescription_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getKeywords_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getCategory_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getType_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getSmallImage_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getMediumImage_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getLargeImage_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getWeight_0"))
                JR.send(vector, "jm_add_1", JR.toString(JR.send(itemInterface, "jm_getPrice_0")))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getComment_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getCustoms_0"))
                JR.send(vector, "jm_add_1", JR.send(itemInterface, "jm_getDownloads_0"))
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", EMPTY_STRING)
                JR.send(vector, "jm_add_1", ZERO_STRING)
                JR.send(vector, "jm_add_1", ZERO_STRING)
                JR.send(vector, "jm_add_1", ZERO_STRING)
                JR.send(vector, "jm_add_1", ZERO_STRING)
                JR.send(this, "jm_insert_1", vector)
                    i <- JR.i32(i + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("Command Success Added: ", JR.str(JR.send(items, "jm_size_0"))), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Command Failed: ", JR.str(JR.toString(vector))), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_insert_2", OrderItemsEntity.jvm_insert_2)

OrderItemsEntity.jvm_setStatus_3 <- function(this, orderId, groupId, status) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            updateHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", OrderData.jstatic_ID(), orderId)
            JR.send(whereHashMap, "jm_put_2", ShippingMethodData.jstatic_GROUP(), groupId)
            JR.send(updateHashMap, "jm_put_2", OrderHistoryData.jstatic_STATUS(), status)
            JR.sendSuper(OrderItemsEntity.jclass, this, "jm_updateWhere_2", whereHashMap, updateHashMap)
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
JR.defineMethod(OrderItemsEntity.jclass, "jm_setStatus_3", OrderItemsEntity.jvm_setStatus_3)

OrderItemsEntity.jvm_isEverythingShipped_1 <- function(this, orderId) {
        jcaught1 <- tryCatch({
            itemStatusVector <- JR.sendSuper(OrderItemsEntity.jclass, this, "jm_getColumnWhere_3", OrderHistoryData.jstatic_STATUS(), OrderData.jstatic_ID(), orderId)
            size <- JR.send(itemStatusVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                status <- JR.send(itemStatusVector, "jm_get_1", index)
                if (JR.compareTo(status, OrderHistoryData.jstatic_SHIPPED()) != 0) {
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
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "isEverythingShipped", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_isEverythingShipped_1", OrderItemsEntity.jvm_isEverythingShipped_1)

OrderItemsEntity.jvm_getBasketReview_1 <- function(this, orderId) {
        jcaught1 <- tryCatch({
            basketReview <- BasketReview.jnew_0()
            keyValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyValues, "jm_put_2", OrderData.jstatic_ID(), orderId)
            items <- JR.sendSuper(OrderItemsEntity.jclass, this, "jm_getRows_1", keyValues)
            entryData <- EntryData.jm_getInstance_0()
            if (!is.null(items) && JR.send(items, "jm_size_0") > 0) {
                EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
                itemsArray <- JR.send(items, "jm_toArray_0")
                itemsSize <- JR.alength(itemsArray)
                {
                    i <- 0
                    while (i < itemsSize) {
                    itemHashMap <- JR.aget(itemsArray, i)
                    JR.send(itemHashMap, "jm_put_2", JR.get(this$basicItemData, "INBASKETS"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(entryData, "ENABLE"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(entryData, "TIMECREATED"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(entryData, "LASTMODIFIED"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(this$basicItemData, "GROUPS"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(this$basicItemData, "OPTIONS"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(this$basicItemData, "PERMISSIONS"), EMPTY_STRING)
                    JR.send(itemHashMap, "jm_put_2", JR.get(this$basicItemData, "SPECIALS"), EMPTY_STRING)
                    item <- Item.jnew_1(itemHashMap)
                    JR.send(basketReview, "jm_addItem_1", item)
                        i <- JR.i32(i + 1)
                    }
                }
                return(basketReview)
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getBasketReview", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_getBasketReview_1", OrderItemsEntity.jvm_getBasketReview_1)

OrderItemsEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- EntryData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "CREATE TABLE ")
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", " (")
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_ID())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingMethodData.jstatic_GROUP())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", UserData.jstatic_USERNAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "NUMBER"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "NEWORUSED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "SUMMARY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "DISTRIBUTOR"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "IDUSEDBYDISTRIBUTOR"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "PRODUCEDBY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "PRODUCTIONDATE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "STARTPRODUCTIONDATE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "DESCRIPTION"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "KEYWORDS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "CATEGORY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "TYPE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "SMALLIMAGE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "MEDIUMIMAGE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "LARGEIMAGE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "WEIGHT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "PRICE"))
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(20) NOT NULL,")
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "COMMENT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "CUSTOMS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "DOWNLOADS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", ShippingMethodData.jstatic_COST())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_TAX())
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
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "SPECIAL"))
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(255) ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_STATUS())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_CANCELINFO())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_CANCELTYPE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_SHIPPEDDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_ORDERDATE())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_TRANSDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", OrderHistoryData.jstatic_CANCELDATE())
        JR.send(stringBuffer, "jm_append_1", " BIGINT(19) UNSIGNED ,")
        JR.send(stringBuffer, "jm_append_1", "PRIMARY KEY(")
        JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID"))
        JR.send(stringBuffer, "jm_append_1", ") )")
        return(JR.toString(stringBuffer))
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_createTableStatement_0", OrderItemsEntity.jvm_createTableStatement_0)

OrderItemsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(OrderItemsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_createTable_0", OrderItemsEntity.jvm_createTable_0)

OrderItemsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(OrderItemsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_dropTable_0", OrderItemsEntity.jvm_dropTable_0)

OrderItemsEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(OrderItemsEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(OrderItemsEntity.jclass, "jm_insert_1", OrderItemsEntity.jvm_insert_1)



