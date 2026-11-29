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
# package org.allbinary.data.tables.user.commerce.inventory.item.customs

CustomItemsEntity.jclass <- JR.newClass("CustomItemsEntity", function() AbSqlBean.jclass, function() list(CustomItemsEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
CustomItemsEntity.jclinitDone <- FALSE
CustomItemsEntity.jclinit <- function() {
    if (!CustomItemsEntity.jclinitDone) {
        CustomItemsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomItemsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "customitems"
    invisible(NULL)
}

CustomItemsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        CustomItemsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
CustomItemsEntity.jnew_0 <- function() { this <- JR.newObject(CustomItemsEntity.jclass); CustomItemsEntity.jinit_0(this); this }

CustomItemsEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(CustomItemsEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(CustomItemsEntity.jclass, "jm_insert_1", CustomItemsEntity.jvm_insert_1)

CustomItemsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(CustomItemsEntity.jclass, this, "jm_deleteWhere_2", JR.get(this$basicItemData, "ID"), value)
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
JR.defineMethod(CustomItemsEntity.jclass, "jm_delete_1", CustomItemsEntity.jvm_delete_1)

CustomItemsEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", DynamicObjectData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", CustomItemData.jstatic_PACKAGE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CustomItemsEntity.jclass, "jm_createTableStatement_0", CustomItemsEntity.jvm_createTableStatement_0)

CustomItemsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(CustomItemsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(CustomItemsEntity.jclass, "jm_createTable_0", CustomItemsEntity.jvm_createTable_0)

CustomItemsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(CustomItemsEntity.jclass, this, "jm_updateWhere_3", JR.get(this$basicItemData, "ID"), JR.send(updatedValues, "jm_get_1", JR.get(this$basicItemData, "ID")), updatedValues)
}
JR.defineMethod(CustomItemsEntity.jclass, "jm_update_1", CustomItemsEntity.jvm_update_1)

CustomItemsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(CustomItemsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(CustomItemsEntity.jclass, "jm_dropTable_0", CustomItemsEntity.jvm_dropTable_0)



