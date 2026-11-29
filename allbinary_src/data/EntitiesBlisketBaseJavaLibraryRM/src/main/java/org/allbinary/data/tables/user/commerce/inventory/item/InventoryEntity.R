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
# package org.allbinary.data.tables.user.commerce.inventory.item

InventoryEntity.jclass <- JR.newClass("InventoryEntity", function() AbSqlBean.jclass, function() list(InventoryEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
InventoryEntity.jclinitDone <- FALSE
InventoryEntity.jclinit <- function() {
    if (!InventoryEntity.jclinitDone) {
        InventoryEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InventoryEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "basicinventory"
    invisible(NULL)
}

InventoryEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        InventoryEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
InventoryEntity.jnew_0 <- function() { this <- JR.newObject(InventoryEntity.jclass); InventoryEntity.jinit_0(this); this }

InventoryEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(InventoryEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(InventoryEntity.jclass, "jm_insert_1", InventoryEntity.jvm_insert_1)

InventoryEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(InventoryEntity.jclass, this, "jm_deleteWhere_2", JR.get(this$basicItemData, "ID"), value)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, JR.get(this$commonStrings, "delete"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "delete"), e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InventoryEntity.jclass, "jm_delete_1", InventoryEntity.jvm_delete_1)

InventoryEntity.jvm_getItems_1 <- function(this, storeFrontInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Getting Items For: ", JR.str(JR.send(storeFrontInterface, "jm_getName_0"))), this, "getItems")
        }
        itemVector <- BasicArrayListD.jnew_0()
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        itemHashMapVector <- JR.sendSuper(InventoryEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(itemHashMapVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            itemHashMap <- JR.send(itemHashMapVector, "jm_get_1", i)
            if (!is.null(itemHashMap)) {
                category <- JR.send(itemHashMap, "jm_get_1", JR.get(this$basicItemData, "CATEGORY"))
                if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", category) && JR.startsWith(category, JR.send(storeFrontInterface, "jm_getCategoryPath_0"))) {
                    JR.send(itemVector, "jm_add_1", BasicItem.jnew_1(itemHashMap))
                }
            }
                i <- JR.i32(i + 1)
            }
        }
        return(itemVector)
}
JR.defineMethod(InventoryEntity.jclass, "jm_getItems_1", InventoryEntity.jvm_getItems_1)

InventoryEntity.jvm_getItem_1 <- function(this, id) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(this$basicItemData, "ID"), id)
        itemHashMap <- JR.sendSuper(InventoryEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (!is.null(itemHashMap)) {
            return(BasicItem.jnew_1(itemHashMap))
        } else {
            return(NULL)
        }
}
JR.defineMethod(InventoryEntity.jclass, "jm_getItem_1", InventoryEntity.jvm_getItem_1)

InventoryEntity.jvm_getWeight_1 <- function(this, id) {
        return(JR.sendSuper(InventoryEntity.jclass, this, "jm_getField_3", JR.get(this$basicItemData, "ID"), id, JR.get(this$basicItemData, "WEIGHT")))
}
JR.defineMethod(InventoryEntity.jclass, "jm_getWeight_1", InventoryEntity.jvm_getWeight_1)

InventoryEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "NUMBER"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "INBASKETS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "WEIGHT"))
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(20) NOT NULL,")
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE"))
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
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "PRICE"))
        JR.send(stringBuffer, "jm_append_1", " VARCHAR(20) NOT NULL,")
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "COMMENT"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "CUSTOMS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "DOWNLOADS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "GROUPS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "OPTIONS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "PERMISSIONS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "SPECIALS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$basicItemData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(InventoryEntity.jclass, "jm_createTableStatement_0", InventoryEntity.jvm_createTableStatement_0)

InventoryEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(InventoryEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(InventoryEntity.jclass, "jm_createTable_0", InventoryEntity.jvm_createTable_0)

InventoryEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(InventoryEntity.jclass, this, "jm_updateWhere_3", JR.get(this$basicItemData, "ID"), JR.send(updatedValues, "jm_get_1", JR.get(this$basicItemData, "ID")), updatedValues)
}
JR.defineMethod(InventoryEntity.jclass, "jm_update_1", InventoryEntity.jvm_update_1)

InventoryEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(InventoryEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(InventoryEntity.jclass, "jm_dropTable_0", InventoryEntity.jvm_dropTable_0)

InventoryEntity.jvm_deleteWhere_2 <- function(this, key, value) {
        JR.sendSuper(InventoryEntity.jclass, this, "jm_deleteWhere_2", key, value)
}
JR.defineMethod(InventoryEntity.jclass, "jm_deleteWhere_2", InventoryEntity.jvm_deleteWhere_2)



