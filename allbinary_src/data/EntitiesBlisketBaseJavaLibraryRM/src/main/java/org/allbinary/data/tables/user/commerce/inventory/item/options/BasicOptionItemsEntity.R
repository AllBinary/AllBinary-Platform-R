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
# package org.allbinary.data.tables.user.commerce.inventory.item.options

BasicOptionItemsEntity.jclass <- JR.newClass("BasicOptionItemsEntity", function() AbSqlBean.jclass, function() list(BasicOptionItemsEntityInterface.jclass),
    list(logUtil = NULL, basicItemData = NULL, tableName = NULL), FALSE)
BasicOptionItemsEntity.jclinitDone <- FALSE
BasicOptionItemsEntity.jclinit <- function() {
    if (!BasicOptionItemsEntity.jclinitDone) {
        BasicOptionItemsEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicOptionItemsEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicItemData <- BasicItemData.jm_getInstance_0()
    this$tableName <- "basicoptionitems"
    invisible(NULL)
}

BasicOptionItemsEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        BasicOptionItemsEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
BasicOptionItemsEntity.jnew_0 <- function() { this <- JR.newObject(BasicOptionItemsEntity.jclass); BasicOptionItemsEntity.jinit_0(this); this }

BasicOptionItemsEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(BasicOptionItemsEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_insert_1", BasicOptionItemsEntity.jvm_insert_1)

BasicOptionItemsEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(BasicOptionItemsEntity.jclass, this, "jm_deleteWhere_2", JR.get(this$basicItemData, "ID"), value)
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
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_delete_1", BasicOptionItemsEntity.jvm_delete_1)

BasicOptionItemsEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_TITLE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_DEFAULT_OPTION_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_DEFAULT_OPTION_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_ONE_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_ONE_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_TWO_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_TWO_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_THREE_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_THREE_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_FOUR_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_FOUR_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_FIVE_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_FIVE_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_SIX_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_SIX_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_SEVEN_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_EIGHT_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_NINE_ITEM()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", BasicOptionItemData.jstatic_OPTION_ONE_NINE_VALUE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(this$basicItemData, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_createTableStatement_0", BasicOptionItemsEntity.jvm_createTableStatement_0)

BasicOptionItemsEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(BasicOptionItemsEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_createTable_0", BasicOptionItemsEntity.jvm_createTable_0)

BasicOptionItemsEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(BasicOptionItemsEntity.jclass, this, "jm_updateWhere_3", JR.get(this$basicItemData, "ID"), JR.send(updatedValues, "jm_get_1", JR.get(this$basicItemData, "ID")), updatedValues)
}
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_update_1", BasicOptionItemsEntity.jvm_update_1)

BasicOptionItemsEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(BasicOptionItemsEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(BasicOptionItemsEntity.jclass, "jm_dropTable_0", BasicOptionItemsEntity.jvm_dropTable_0)



