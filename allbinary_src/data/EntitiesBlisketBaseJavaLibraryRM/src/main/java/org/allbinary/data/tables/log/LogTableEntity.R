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
# package org.allbinary.data.tables.log

LogTableEntity.jclass <- JR.newClass("LogTableEntity", function() AbSqlBean.jclass, function() list(LogTableEntityInterface.jclass),
    list(tableName = NULL), FALSE)
LogTableEntity.jclinitDone <- FALSE
LogTableEntity.jclinit <- function() {
    if (!LogTableEntity.jclinitDone) {
        LogTableEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogTableEntity.jfields <- function(this) {
    this$tableName <- "log"
    invisible(NULL)
}

LogTableEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, LogDbInitInfo.jnew_0())
        LogTableEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
LogTableEntity.jnew_0 <- function() { this <- JR.newObject(LogTableEntity.jclass); LogTableEntity.jinit_0(this); this }

LogTableEntity.jvm_createTableStatement_0 <- function(this) {
        abeHttpRequestInfoData <- AbeHttpRequestInfoData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", JR.get(this$sqlStrings, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(abeHttpRequestInfoData, "HTTP_USER_AGENT")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(abeHttpRequestInfoData, "REMOTE_HOST")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN")), "jm_append_1", JR.get(abeHttpRequestInfoData, "REMOTE_ADDRESS")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(abeHttpRequestInfoData, "REQUEST_FILE_PATH")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(abeHttpRequestInfoData, "REMOTE_PORT")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", JR.get(this$sqlStrings, "ID")), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(LogTableEntity.jclass, "jm_createTableStatement_0", LogTableEntity.jvm_createTableStatement_0)

LogTableEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(LogTableEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(LogTableEntity.jclass, "jm_createTable_0", LogTableEntity.jvm_createTable_0)

LogTableEntity.jvm_deleteWhere_2 <- function(this, key, value) {
        JR.sendSuper(LogTableEntity.jclass, this, "jm_deleteWhere_2", key, value)
}
JR.defineMethod(LogTableEntity.jclass, "jm_deleteWhere_2", LogTableEntity.jvm_deleteWhere_2)

LogTableEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(LogTableEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(LogTableEntity.jclass, "jm_insert_1", LogTableEntity.jvm_insert_1)

LogTableEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(LogTableEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(LogTableEntity.jclass, "jm_dropTable_0", LogTableEntity.jvm_dropTable_0)



