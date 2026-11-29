# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.data.tables.generator

IdGeneratorEntity.jclass <- JR.newClass("IdGeneratorEntity", function() AbSqlBean.jclass, function() list(IdGeneratorEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL, tableData = NULL, NAME = NULL, VALUE = NULL), FALSE)
IdGeneratorEntity.jclinitDone <- FALSE
IdGeneratorEntity.jclinit <- function() {
    if (!IdGeneratorEntity.jclinitDone) {
        IdGeneratorEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IdGeneratorEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "idgenerator"
    invisible(NULL)
    this$NAME <- "NAME"
    this$VALUE <- "VALUE"
    invisible(NULL)
}

IdGeneratorEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        IdGeneratorEntity.jfields(this)
        this$tableData <- JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", this$NAME), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", this$VALUE), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", this$NAME), "jm_append_1", JR.get(this$sqlStrings, "END")))
        JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
IdGeneratorEntity.jnew_0 <- function() { this <- JR.newObject(IdGeneratorEntity.jclass); IdGeneratorEntity.jinit_0(this); this }

IdGeneratorEntity.jvm_get_1 <- function(this, name) {
        keysAndValues <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(keysAndValues, "jm_put_2", this$NAME, name)
        hashMap <- JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_getRow_1", keysAndValues)
        if (JR.compareTo((JR.send(hashMap, "jm_get_1", this$NAME)), name) != 0) {
            JR.throw(Exception.jnew_1("results do not match"))
        }
        value <- JR.send(hashMap, "jm_get_1", this$VALUE)
        return(Long.jm_parseLong_1(value))
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_get_1", IdGeneratorEntity.jvm_get_1)

IdGeneratorEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_insert_1", values)
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_insert_1", IdGeneratorEntity.jvm_insert_1)

IdGeneratorEntity.jvm_delete_1 <- function(this, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_deleteWhere_2", this$NAME, value)
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, JR.get(this$commonStrings, "delete"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "delete"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_delete_1", IdGeneratorEntity.jvm_delete_1)

IdGeneratorEntity.jvm_update_2 <- function(this, name, value) {
        map <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(map, "jm_put_2", this$NAME, name)
        JR.send(map, "jm_put_2", this$VALUE, JR.toString(value))
        JR.send(this, "jm_update_1", map)
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_update_2", IdGeneratorEntity.jvm_update_2)

IdGeneratorEntity.jvm_update_1 <- function(this, hashMap) {
        JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_updateWhere_3", this$NAME, JR.send(hashMap, "jm_get_1", this$NAME), hashMap)
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_update_1", IdGeneratorEntity.jvm_update_1)

IdGeneratorEntity.jvm_createTable_0 <- function(this) {
        returnStr <- JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_createTable_1", this$tableData)
        return(returnStr)
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_createTable_0", IdGeneratorEntity.jvm_createTable_0)

IdGeneratorEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_dropTable_0", IdGeneratorEntity.jvm_dropTable_0)

IdGeneratorEntity.jvm_deleteWhere_2 <- function(this, key, value) {
        JR.sendSuper(IdGeneratorEntity.jclass, this, "jm_deleteWhere_2", key, value)
}
JR.defineMethod(IdGeneratorEntity.jclass, "jm_deleteWhere_2", IdGeneratorEntity.jvm_deleteWhere_2)



