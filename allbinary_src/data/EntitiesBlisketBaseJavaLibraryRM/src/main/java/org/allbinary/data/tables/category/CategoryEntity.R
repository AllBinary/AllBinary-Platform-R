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
# package org.allbinary.data.tables.category

CategoryEntity.jclass <- JR.newClass("CategoryEntity", function() AbSqlBean.jclass, function() list(CategoryEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
CategoryEntity.jclinitDone <- FALSE
CategoryEntity.jclinit <- function() {
    if (!CategoryEntity.jclinitDone) {
        CategoryEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CategoryEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "categories"
    invisible(NULL)
}

CategoryEntity.jinit_1 <- function(this, categoryFactoryInterface) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        CategoryEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
CategoryEntity.jnew_1 <- function(jp1) { this <- JR.newObject(CategoryEntity.jclass); CategoryEntity.jinit_1(this, jp1); this }

CategoryEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, InventoryDbInitInfo.jnew_0())
        CategoryEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
CategoryEntity.jnew_0 <- function() { this <- JR.newObject(CategoryEntity.jclass); CategoryEntity.jinit_0(this); this }

CategoryEntity.jvm_insert_1 <- function(this, jp1) {
}
JR.defineMethod(CategoryEntity.jclass, "jm_insert_1", CategoryEntity.jvm_insert_1)

CategoryEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(CategoryEntity.jclass, this, "jm_deleteWhere_2", JR.get(CategoryData.jm_getInstance_0(), "NAME"), value)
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
JR.defineMethod(CategoryEntity.jclass, "jm_delete_1", CategoryEntity.jvm_delete_1)

CategoryEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CategoryData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CategoryData.jm_getInstance_0(), "LEVEL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CategoryData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(CategoryEntity.jclass, "jm_createTableStatement_0", CategoryEntity.jvm_createTableStatement_0)

CategoryEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(CategoryEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(CategoryEntity.jclass, "jm_createTable_0", CategoryEntity.jvm_createTable_0)

CategoryEntity.jvm_update_1 <- function(this, updatedValues) {
        JR.sendSuper(CategoryEntity.jclass, this, "jm_updateWhere_3", JR.get(CategoryData.jm_getInstance_0(), "NAME"), JR.send(updatedValues, "jm_get_1", JR.get(CategoryData.jm_getInstance_0(), "NAME")), updatedValues)
}
JR.defineMethod(CategoryEntity.jclass, "jm_update_1", CategoryEntity.jvm_update_1)

CategoryEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(CategoryEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(CategoryEntity.jclass, "jm_dropTable_0", CategoryEntity.jvm_dropTable_0)



