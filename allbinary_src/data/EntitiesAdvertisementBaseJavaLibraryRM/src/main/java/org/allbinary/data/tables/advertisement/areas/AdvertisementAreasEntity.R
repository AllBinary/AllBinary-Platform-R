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
# package org.allbinary.data.tables.advertisement.areas

AdvertisementAreasEntity.jclass <- JR.newClass("AdvertisementAreasEntity", function() AbSqlBean.jclass, function() list(AdvertisementAreasEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
AdvertisementAreasEntity.jclinitDone <- FALSE
AdvertisementAreasEntity.jclinit <- function() {
    if (!AdvertisementAreasEntity.jclinitDone) {
        AdvertisementAreasEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementAreasEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "advertisements"
    invisible(NULL)
}

AdvertisementAreasEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        AdvertisementAreasEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
AdvertisementAreasEntity.jnew_0 <- function() { this <- JR.newObject(AdvertisementAreasEntity.jclass); AdvertisementAreasEntity.jinit_0(this); this }

AdvertisementAreasEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_deleteWhere_2", JR.get(EntryData.jm_getInstance_0(), "ID"), value)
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
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_delete_1", AdvertisementAreasEntity.jvm_delete_1)

AdvertisementAreasEntity.jvm_get_1 <- function(this, storeName) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        hashMapVector <- JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_getRows_1", keysAndValues)
        vector <- BasicArrayListD.jnew_0()
        size <- JR.send(hashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(hashMapVector, "jm_get_1", index)
            if (!is.null(hashMap)) {
                JR.send(vector, "jm_add_1", AdvertisementArea.jnew_1(hashMap))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(vector)
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_get_1", AdvertisementAreasEntity.jvm_get_1)

AdvertisementAreasEntity.jvm_get_2 <- function(this, storeName, advertisementAreaName) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        JR.send(keysAndValues, "jm_put_2", JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME"), advertisementAreaName)
        hashMap <- JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (!is.null(hashMap)) {
            return(AdvertisementArea.jnew_1(hashMap))
        } else {
            return(NULL)
        }
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_get_2", AdvertisementAreasEntity.jvm_get_2)

AdvertisementAreasEntity.jvm_createTableStatement_0 <- function(this) {
        advertisementAreaData <- AdvertisementAreaData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(advertisementAreaData, "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementAreaData, "DESCRIPTION")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementAreaData, "CONSTRAINTS")), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", JR.get(AdvertisementCampaignData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(advertisementAreaData, "NAME")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_createTableStatement_0", AdvertisementAreasEntity.jvm_createTableStatement_0)

AdvertisementAreasEntity.jvm_createTable_0 <- function(this) {
        returnStr <- JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0"))
        return(returnStr)
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_createTable_0", AdvertisementAreasEntity.jvm_createTable_0)

AdvertisementAreasEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_updateWhere_3", JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME")), updatedValues)
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_update_1", AdvertisementAreasEntity.jvm_update_1)

AdvertisementAreasEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_dropTable_0", AdvertisementAreasEntity.jvm_dropTable_0)

AdvertisementAreasEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(AdvertisementAreasEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(AdvertisementAreasEntity.jclass, "jm_insert_1", AdvertisementAreasEntity.jvm_insert_1)



