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
# package org.allbinary.data.tables.user.commerce.inventory.item.groups

BasicGroupItemsEntity.jclass <- JR.newClass("BasicGroupItemsEntity", function() AbSqlBean.jclass, function() list(BasicGroupItemsEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
BasicGroupItemsEntity.jclinitDone <- FALSE
BasicGroupItemsEntity.jclinit <- function() {
    if (!BasicGroupItemsEntity.jclinitDone) {
        BasicGroupItemsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGroupItemsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "basicgroupeditems"
    invisible(NULL)
}

BasicGroupItemsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        BasicGroupItemsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
BasicGroupItemsEntity.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsEntity.jclass); BasicGroupItemsEntity.jinit_0(this); this }

BasicGroupItemsEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(BasicGroupItemsEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_insert_1", BasicGroupItemsEntity.jvm_insert_1)

BasicGroupItemsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(BasicGroupItemsEntity.jclass, this, "jm_deleteWhere_2", JR.get(this$basicItemData, "ID"), value)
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
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_delete_1", BasicGroupItemsEntity.jvm_delete_1)

BasicGroupItemsEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_ONE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_TWO()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_THREE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_FOUR()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_FIVE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_SIX()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_SEVEN()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_EIGHT()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_NINE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicGroupItemData.jstatic_ITEM_TEN()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_createTableStatement_0", BasicGroupItemsEntity.jvm_createTableStatement_0)

BasicGroupItemsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(BasicGroupItemsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_createTable_0", BasicGroupItemsEntity.jvm_createTable_0)

BasicGroupItemsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(BasicGroupItemsEntity.jclass, this, "jm_updateWhere_3", JR.get(this$basicItemData, "ID"), JR.send(updatedValues, "jm_get_1", JR.get(this$basicItemData, "ID")), updatedValues)
}
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_update_1", BasicGroupItemsEntity.jvm_update_1)

BasicGroupItemsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(BasicGroupItemsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(BasicGroupItemsEntity.jclass, "jm_dropTable_0", BasicGroupItemsEntity.jvm_dropTable_0)



