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
# package org.allbinary.data.tables.user.commerce.inventory.item.downloads

DownloadItemsEntity.jclass <- JR.newClass("DownloadItemsEntity", function() AbSqlBean.jclass, function() list(DownloadItemsEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
DownloadItemsEntity.jclinitDone <- FALSE
DownloadItemsEntity.jclinit <- function() {
    if (!DownloadItemsEntity.jclinitDone) {
        DownloadItemsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DownloadItemsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "downloaditems"
    invisible(NULL)
}

DownloadItemsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        DownloadItemsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
DownloadItemsEntity.jnew_0 <- function() { this <- JR.newObject(DownloadItemsEntity.jclass); DownloadItemsEntity.jinit_0(this); this }

DownloadItemsEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(DownloadItemsEntity.jclass, "jm_insert_1", DownloadItemsEntity.jvm_insert_1)

DownloadItemsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_deleteWhere_2", DownloadItemData.jstatic_ID(), value)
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
JR.defineMethod(DownloadItemsEntity.jclass, "jm_delete_1", DownloadItemsEntity.jvm_delete_1)

DownloadItemsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_updateWhere_3", DownloadItemData.jstatic_ID(), JR.send(updatedValues, "jm_get_1", DownloadItemData.jstatic_ID()), updatedValues)
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_update_1", DownloadItemsEntity.jvm_update_1)

DownloadItemsEntity.jvm_getForItem_1 <- function(this, id) {
        returnVector <- BasicArrayListD.jnew_0()
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(this$basicItemData, "ID"), id)
        vector <- JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(vector, "jm_get_1", index)
            JR.send(returnVector, "jm_add_1", DownloadableItem.jnew_1(hashMap))
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Found: ", JR.str(size)), this, "getForItem")
        }
        return(returnVector)
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_getForItem_1", DownloadItemsEntity.jvm_getForItem_1)

DownloadItemsEntity.jvm_getForItem_2 <- function(this, id, downloadItemId) {
        returnVector <- BasicArrayListD.jnew_0()
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(this$basicItemData, "ID"), id)
        JR.send(keysAndValues, "jm_put_2", DownloadItemData.jstatic_ID(), downloadItemId)
        vector <- JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_getRows_1", keysAndValues)
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(vector, "jm_get_1", index)
            JR.send(returnVector, "jm_add_1", DownloadableItem.jnew_1(hashMap))
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Found: ", JR.str(size)), this, "getForItem")
        }
        return(returnVector)
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_getForItem_2", DownloadItemsEntity.jvm_getForItem_2)

DownloadItemsEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", DownloadItemData.jstatic_ID()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_SPECIAL_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_VERSION()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_CHANGES()), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_SYSTEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_PLATFORM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_LICENSE_FILE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", DownloadItemData.jstatic_FILE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_SIZE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_VALID_TIME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", DownloadItemData.jstatic_RETRIES()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", DownloadItemData.jstatic_ID()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_createTableStatement_0", DownloadItemsEntity.jvm_createTableStatement_0)

DownloadItemsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_createTable_0", DownloadItemsEntity.jvm_createTable_0)

DownloadItemsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(DownloadItemsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(DownloadItemsEntity.jclass, "jm_dropTable_0", DownloadItemsEntity.jvm_dropTable_0)



