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
# package org.allbinary.logic.communication.sql

AbSqlTable.jclass <- JR.newClass("AbSqlTable", function() AbSqlBasic.jclass, function() list(),
    list(logUtil = NULL, tableName = NULL, METHOD_CREATED_TABLE = NULL, METHOD_DROP_TABLE = NULL, TABLE_CREATION_SUCCESS = NULL, DROPPED_SUCCESS = NULL), FALSE)
AbSqlTable.jclinitDone <- FALSE
AbSqlTable.jclinit <- function() {
    if (!AbSqlTable.jclinitDone) {
        AbSqlTable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlTable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$METHOD_CREATED_TABLE <- "createTable()"
    this$METHOD_DROP_TABLE <- "dropTable()"
    this$TABLE_CREATION_SUCCESS <- "Table Creation Successful: "
    this$DROPPED_SUCCESS <- " Dropped Successfully"
    invisible(NULL)
}

AbSqlTable.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbSqlBasic.jinit_1(this, databaseConnectionInfoInterface)
        AbSqlTable.jfields(this)
    invisible(this)
}
AbSqlTable.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlTable.jclass); AbSqlTable.jinit_1(this, jp1); this }

AbSqlTable.jvm_setTableName_1 <- function(this, tableName) {
        this$tableName <- tableName
}
JR.defineMethod(AbSqlTable.jclass, "jm_setTableName_1", AbSqlTable.jvm_setTableName_1)

AbSqlTable.jvm_getTableName_0 <- function(this) {
        return(this$tableName)
}
JR.defineMethod(AbSqlTable.jclass, "jm_getTableName_0", AbSqlTable.jvm_getTableName_0)

AbSqlTable.jvm_createTable_1 <- function(this, data) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_executeSQLStatement_1", data)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(this$TABLE_CREATION_SUCCESS), JR.str(this$tableName))), " with statement: ")), JR.str(data)), this, this$METHOD_CREATED_TABLE)
            }
            return(JR.concat(JR.str(this$tableName), JR.str(JR.get(this$sqlStrings, "CREATE_RETURN"))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(JR.concat(JR.str(JR.concat("Table Creation Failed: ", JR.str(this$tableName))), " with statement: ")), JR.str(data)), this, this$METHOD_CREATED_TABLE, e)
            }
            return(JR.concat(JR.str(JR.concat("Failed to Create ", JR.str(this$tableName))), " table."))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTable.jclass, "jm_createTable_1", AbSqlTable.jvm_createTable_1)

AbSqlTable.jvm_dropTable_0 <- function(this) {
        sqlStatement <- JR.concat(JR.str(JR.get(this$sqlStrings, "DROP_TABLE")), JR.str(this$tableName))
        jcaught1 <- tryCatch({
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_DROP_TABLE)
            }
            return(JR.concat(JR.str(this$tableName), JR.str(this$DROPPED_SUCCESS)))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_DROP_TABLE, e)
            }
            return(JR.concat(JR.str(JR.concat("Failed to Drop ", JR.str(this$tableName))), " table."))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlTable.jclass, "jm_dropTable_0", AbSqlTable.jvm_dropTable_0)



