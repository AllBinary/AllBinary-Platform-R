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
# package org.allbinary.data.tables.advertisement.campaign.internal

AdvertisementCampaignInternalEntity.jclass <- JR.newClass("AdvertisementCampaignInternalEntity", function() AbSqlBean.jclass, function() list(AdvertisementCampaignInternalEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
AdvertisementCampaignInternalEntity.jclinitDone <- FALSE
AdvertisementCampaignInternalEntity.jclinit <- function() {
    if (!AdvertisementCampaignInternalEntity.jclinitDone) {
        AdvertisementCampaignInternalEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementCampaignInternalEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "adCampaignInternal"
    invisible(NULL)
}

AdvertisementCampaignInternalEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        AdvertisementCampaignInternalEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
AdvertisementCampaignInternalEntity.jnew_0 <- function() { this <- JR.newObject(AdvertisementCampaignInternalEntity.jclass); AdvertisementCampaignInternalEntity.jinit_0(this); this }

AdvertisementCampaignInternalEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_deleteWhere_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), value)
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
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_delete_1", AdvertisementCampaignInternalEntity.jvm_delete_1)

AdvertisementCampaignInternalEntity.jvm_getCampaignsInStore_1 <- function(this, storeName) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        hashMapVector <- JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_getRows_1", keysAndValues)
        vector <- BasicArrayListD.jnew_0()
        size <- JR.send(hashMapVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            hashMap <- JR.send(hashMapVector, "jm_get_1", index)
            if (!is.null(hashMap)) {
                JR.send(vector, "jm_add_1", AdvertisementCampaign.jnew_1(hashMap))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(AdvertisementCampaigns.jnew_1(vector))
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_getCampaignsInStore_1", AdvertisementCampaignInternalEntity.jvm_getCampaignsInStore_1)

AdvertisementCampaignInternalEntity.jvm_get_2 <- function(this, storeName, name) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), storeName)
        JR.send(keysAndValues, "jm_put_2", JR.get(AdvertisementCampaignData.jm_getInstance_0(), "NAME"), name)
        hashMap <- JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (!is.null(hashMap)) {
            return(AdvertisementCampaign.jnew_1(hashMap))
        } else {
            return(NULL)
        }
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_get_2", AdvertisementCampaignInternalEntity.jvm_get_2)

AdvertisementCampaignInternalEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_updateWhere_3", JR.get(JR.send(EntryData.jm_getInstance_0(), "jm_getInstance_0"), "ID"), JR.send(updatedValues, "jm_get_1", JR.get(JR.send(EntryData.jm_getInstance_0(), "jm_getInstance_0"), "ID")), updatedValues)
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_update_1", AdvertisementCampaignInternalEntity.jvm_update_1)

AdvertisementCampaignInternalEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- JR.send(EntryData.jm_getInstance_0(), "jm_getInstance_0")
        advertisementCampaignData <- AdvertisementCampaignData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementCampaignData, "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementCampaignData, "DESCRIPTION")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(advertisementCampaignData, "CONFIG")), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", JR.get(TimeData.jm_getInstance_0(), "START")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(TimeData.jm_getInstance_0(), "END")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(entryData, "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(entryData, "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(entryData, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_createTableStatement_0", AdvertisementCampaignInternalEntity.jvm_createTableStatement_0)

AdvertisementCampaignInternalEntity.jvm_createTable_0 <- function(this) {
        returnStr <- JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0"))
        return(returnStr)
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_createTable_0", AdvertisementCampaignInternalEntity.jvm_createTable_0)

AdvertisementCampaignInternalEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_dropTable_0", AdvertisementCampaignInternalEntity.jvm_dropTable_0)

AdvertisementCampaignInternalEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(AdvertisementCampaignInternalEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(AdvertisementCampaignInternalEntity.jclass, "jm_insert_1", AdvertisementCampaignInternalEntity.jvm_insert_1)



