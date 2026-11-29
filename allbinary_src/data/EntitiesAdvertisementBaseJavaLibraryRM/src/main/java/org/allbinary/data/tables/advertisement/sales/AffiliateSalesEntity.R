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
# package org.allbinary.data.tables.advertisement.sales

AffiliateSalesEntity.jclass <- JR.newClass("AffiliateSalesEntity", function() AbSqlBean.jclass, function() list(AffiliateSalesEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
AffiliateSalesEntity.jclinitDone <- FALSE
AffiliateSalesEntity.jclinit <- function() {
    if (!AffiliateSalesEntity.jclinitDone) {
        AffiliateSalesEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AffiliateSalesEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "affiliate"
    invisible(NULL)
}

AffiliateSalesEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        AffiliateSalesEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
AffiliateSalesEntity.jnew_0 <- function() { this <- JR.newObject(AffiliateSalesEntity.jclass); AffiliateSalesEntity.jinit_0(this); this }

AffiliateSalesEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(AffiliateSalesEntity.jclass, this, "jm_deleteWhere_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), value)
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
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_delete_1", AffiliateSalesEntity.jvm_delete_1)

AffiliateSalesEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- EntryData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(entryData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", GroupData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", DynamicObjectData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(entryData, "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(entryData, "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(entryData, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_createTableStatement_0", AffiliateSalesEntity.jvm_createTableStatement_0)

AffiliateSalesEntity.jvm_createTable_0 <- function(this) {
        returnStr <- JR.sendSuper(AffiliateSalesEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0"))
        return(returnStr)
}
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_createTable_0", AffiliateSalesEntity.jvm_createTable_0)

AffiliateSalesEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(AffiliateSalesEntity.jclass, this, "jm_updateWhere_3", JR.get(EntryData.jm_getInstance_0(), "ID"), JR.send(updatedValues, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "ID")), updatedValues)
}
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_update_1", AffiliateSalesEntity.jvm_update_1)

AffiliateSalesEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(AffiliateSalesEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_dropTable_0", AffiliateSalesEntity.jvm_dropTable_0)

AffiliateSalesEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(AffiliateSalesEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(AffiliateSalesEntity.jclass, "jm_insert_1", AffiliateSalesEntity.jvm_insert_1)



