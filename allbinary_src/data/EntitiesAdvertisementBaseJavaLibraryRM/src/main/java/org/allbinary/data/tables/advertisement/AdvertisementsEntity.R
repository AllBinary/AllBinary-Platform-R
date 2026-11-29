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
# package org.allbinary.data.tables.advertisement

AdvertisementsEntity.jclass <- JR.newClass("AdvertisementsEntity", function() AbSqlBean.jclass, function() list(AdvertisementsEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL, j_INDEX = NULL), FALSE)
AdvertisementsEntity.jclinitDone <- FALSE
AdvertisementsEntity.jclinit <- function() {
    if (!AdvertisementsEntity.jclinitDone) {
        AdvertisementsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "advertisements"
    this$j_INDEX <- "_index"
    invisible(NULL)
}

AdvertisementsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        AdvertisementsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
AdvertisementsEntity.jnew_0 <- function() { this <- JR.newObject(AdvertisementsEntity.jclass); AdvertisementsEntity.jinit_0(this); this }

AdvertisementsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_deleteWhere_2", JR.get(EntryData.jm_getInstance_0(), "ID"), value)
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
JR.defineMethod(AdvertisementsEntity.jclass, "jm_delete_1", AdvertisementsEntity.jvm_delete_1)

AdvertisementsEntity.jvm_get_1 <- function(this, storeName) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        hashMapVector <- JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_getRows_1", keysAndValues)
        vector <- BasicArrayListD.jnew_0()
        size <- JR.send(hashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(hashMapVector, "jm_get_1", index)
                index <- JR.i32(index + 1)
            }
        }
        return(vector)
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_get_1", AdvertisementsEntity.jvm_get_1)

AdvertisementsEntity.jvm_get_2 <- function(this, storeName, advertismentName) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        JR.send(keysAndValues, "jm_put_2", JR.get(AdvertisementData.jm_getInstance_0(), "NAME"), advertismentName)
        hashMap <- JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_getRow_1", keysAndValues)
        return(NULL)
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_get_2", AdvertisementsEntity.jvm_get_2)

AdvertisementsEntity.jvm_createTableStatement_0 <- function(this) {
        advertisementData <- AdvertisementData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0")), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(advertisementData, "NAME")), "jm_append_1", this$j_INDEX), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(advertisementData, "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementData, "DESCRIPTION")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", DynamicObjectData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(advertisementData, "NAME")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_createTableStatement_0", AdvertisementsEntity.jvm_createTableStatement_0)

AdvertisementsEntity.jvm_createTable_0 <- function(this) {
        returnStr <- JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0"))
        return(returnStr)
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_createTable_0", AdvertisementsEntity.jvm_createTable_0)

AdvertisementsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_updateWhere_3", JR.get(EntryData.jm_getInstance_0(), "ID"), JR.send(updatedValues, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ID")), updatedValues)
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_update_1", AdvertisementsEntity.jvm_update_1)

AdvertisementsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_dropTable_0", AdvertisementsEntity.jvm_dropTable_0)

AdvertisementsEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(AdvertisementsEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(AdvertisementsEntity.jclass, "jm_insert_1", AdvertisementsEntity.jvm_insert_1)



