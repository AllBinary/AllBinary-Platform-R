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

AbSqlColumn.jclass <- JR.newClass("AbSqlColumn", function() AbSqlTable.jclass, function() list(),
    list(logUtil = NULL, LARGEST_INT_VALUE_IN_COLUMN = NULL, METHOD_GET_LARGETS_INTEGER_IN_COLUMN = NULL, METHOD_GET_COLUMN = NULL, METHOD_GET_COLUMN_WHERE = NULL, INVALID_RESULT = NULL), FALSE)
AbSqlColumn.jclinitDone <- FALSE
AbSqlColumn.jclinit <- function() {
    if (!AbSqlColumn.jclinitDone) {
        AbSqlColumn.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlColumn.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$LARGEST_INT_VALUE_IN_COLUMN <- "\nLargest Int Value in column: "
    this$METHOD_GET_LARGETS_INTEGER_IN_COLUMN <- "getLargestIntegerInColumn"
    this$METHOD_GET_COLUMN <- "getColumn"
    this$METHOD_GET_COLUMN_WHERE <- "getColumnWhere"
    this$INVALID_RESULT <- "-1"
    invisible(NULL)
}

AbSqlColumn.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbSqlTable.jinit_1(this, databaseConnectionInfoInterface)
        AbSqlColumn.jfields(this)
    invisible(this)
}
AbSqlColumn.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlColumn.jclass); AbSqlColumn.jinit_1(this, jp1); this }

AbSqlColumn.jvm_getLargestIntegerInColumnWhere_3 <- function(this, columnName, key, value) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        JR.send(stringBuffer, "jm_append_1", columnName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        JR.send(stringBuffer, "jm_append_1", key)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
        JR.send(stringBuffer, "jm_append_1", value)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
        sqlStatement <- JR.toString(stringBuffer)
        jcaught1 <- tryCatch({
            largest <- 0
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            while (JR.send(rset, "jm_next_0")) {
                intValue <- JR.send(rset, "jm_getInt_1", columnName)
                if (intValue > largest) {
                    largest <- intValue
                }
            }
            largestAsString <- JR.toString(largest)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL"))
                JR.send(stringBuffer, "jm_append_1", sqlStatement)
                JR.send(stringBuffer, "jm_append_1", this$LARGEST_INT_VALUE_IN_COLUMN)
                JR.send(stringBuffer, "jm_append_1", largestAsString)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET_LARGETS_INTEGER_IN_COLUMN)
            }
            return(largestAsString)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_GET_LARGETS_INTEGER_IN_COLUMN, e)
            }
            return(this$INVALID_RESULT)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlColumn.jclass, "jm_getLargestIntegerInColumnWhere_3", AbSqlColumn.jvm_getLargestIntegerInColumnWhere_3)

AbSqlColumn.jvm_getColumn_1 <- function(this, columnName) {
        column <- BasicArrayListD.jnew_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        JR.send(stringBuffer, "jm_append_1", columnName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        sqlStatement <- JR.toString(stringBuffer)
        jcaught1 <- tryCatch({
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            while (JR.send(rset, "jm_next_0")) {
                field <- JR.toString(JR.send(rset, "jm_getObject_1", columnName))
                JR.send(column, "jm_add_1", field)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL"))
                JR.send(stringBuffer, "jm_append_1", sqlStatement)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "COLUMN_VALUE"))
                JR.send(stringBuffer, "jm_append_1", JR.toString(column))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET_COLUMN)
            }
            return(column)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_GET_COLUMN, e)
            }
            return(column)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlColumn.jclass, "jm_getColumn_1", AbSqlColumn.jvm_getColumn_1)

AbSqlColumn.jvm_getColumnWhere_3 <- function(this, columnName, key, value) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        JR.send(stringBuffer, "jm_append_1", columnName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        JR.send(stringBuffer, "jm_append_1", key)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
        JR.send(stringBuffer, "jm_append_1", value)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
        sqlStatement <- JR.toString(stringBuffer)
        column <- BasicArrayListD.jnew_0()
        rset <- NULL
        field <- NULL
        jcaught1 <- tryCatch({
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            while (JR.send(rset, "jm_next_0")) {
                field <- JR.toString(JR.send(rset, "jm_getObject_1", columnName))
                JR.send(column, "jm_add_1", field)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL"))
                JR.send(stringBuffer, "jm_append_1", sqlStatement)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "COLUMN_VALUE"))
                JR.send(stringBuffer, "jm_append_1", JR.toString(column))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET_COLUMN_WHERE)
            }
            return(column)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_GET_COLUMN_WHERE, e)
            }
            return(column)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlColumn.jclass, "jm_getColumnWhere_3", AbSqlColumn.jvm_getColumnWhere_3)



