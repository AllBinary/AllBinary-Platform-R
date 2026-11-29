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

AbSqlRow.jclass <- JR.newClass("AbSqlRow", function() AbSqlColumn.jclass, function() list(),
    list(logUtil = NULL, EQUAL_QUOTE = NULL, ESCAPE_QUOTES = NULL, GET_ROW = NULL, METHOD_GET_ROW = NULL, METHOD_GET_ROWS = NULL, METHOD_GET_ALL_ROWS = NULL, METHOD_UPDATE_WHERE = NULL, METHOD_GET_ROWS_WHERE_BETWEEN = NULL, METHOD_DELETE_WHERE = NULL, ROW_VALUE_LABEL = NULL, ROW_VALUES_LABEL = NULL, NO_RESULTS_IN_RESULT_SET = NULL, COLUMN_NAME_LABEL = NULL, INSERT_END = NULL), FALSE)
AbSqlRow.jclinitDone <- FALSE
AbSqlRow.jclinit <- function() {
    if (!AbSqlRow.jclinitDone) {
        AbSqlRow.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlRow.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$EQUAL_QUOTE <- "=\""
    this$ESCAPE_QUOTES <- "\\\""
    this$GET_ROW <- "Row Value: "
    this$METHOD_GET_ROW <- "getRow()"
    this$METHOD_GET_ROWS <- "getRows()"
    this$METHOD_GET_ALL_ROWS <- "getAllRows()"
    this$METHOD_UPDATE_WHERE <- "updateWhere()"
    this$METHOD_GET_ROWS_WHERE_BETWEEN <- "getRowsWhereBetween()"
    this$METHOD_DELETE_WHERE <- "deleteWhere()"
    this$ROW_VALUE_LABEL <- "Row Value: "
    this$ROW_VALUES_LABEL <- "Row Values: "
    this$NO_RESULTS_IN_RESULT_SET <- "No Results in ResultSet"
    this$COLUMN_NAME_LABEL <- "columnName: "
    this$INSERT_END <- "')"
    invisible(NULL)
}

AbSqlRow.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbSqlColumn.jinit_1(this, databaseConnectionInfoInterface)
        AbSqlRow.jfields(this)
    invisible(this)
}
AbSqlRow.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlRow.jclass); AbSqlRow.jinit_1(this, jp1); this }

AbSqlRow.jvm_getValue_1 <- function(this, value) {
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", value)) {
            return(JR.get(this$stringUtil, "EMPTY_STRING"))
        } else {
            return(value)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getValue_1", AbSqlRow.jvm_getValue_1)

AbSqlRow.jvm_updateWhere_3 <- function(this, key, value, updatedKeyValuePairs) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "UPDATE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SET"))
        jcaught1 <- tryCatch({
            keyArray <- JR.send(JR.send(updatedKeyValuePairs, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                i <- 0
                while (i < size) {
                columnName <- JR.toString(JR.aget(keyArray, i))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
                JR.send(stringBuffer, "jm_append_1", columnName)
                JR.send(stringBuffer, "jm_append_1", this$EQUAL_QUOTE)
                columnValue <- JR.send(updatedKeyValuePairs, "jm_get_1", columnName)
                if (is.null(columnValue)) {
                    columnValue <- JR.get(this$stringUtil, "EMPTY_STRING")
                } else {
                    columnValue <- JR.send(Replace.jnew_2(JR.get(this$sqlStrings, "CLOSE_QUOTE"), this$ESCAPE_QUOTES), "jm_all_1", columnValue)
                }
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", columnValue))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (i < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "COMMA"))
                }
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
            JR.send(stringBuffer, "jm_append_1", key)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_UPDATE_WHERE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_UPDATE_WHERE, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_updateWhere_3", AbSqlRow.jvm_updateWhere_3)

AbSqlRow.jvm_updateWhere_2 <- function(this, whereKeyValuePairs, updatedKeyValuePairs) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "UPDATE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SET"))
        jcaught1 <- tryCatch({
            keyArray <- JR.send(JR.send(updatedKeyValuePairs, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                i <- 0
                while (i < size) {
                columnName <- JR.toString(JR.aget(keyArray, i))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
                JR.send(stringBuffer, "jm_append_1", columnName)
                JR.send(stringBuffer, "jm_append_1", this$EQUAL_QUOTE)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$COLUMN_NAME_LABEL), JR.str(columnName)), this, this$METHOD_UPDATE_WHERE)
                }
                columnValue <- JR.send(updatedKeyValuePairs, "jm_get_1", columnName)
                if (is.null(columnValue)) {
                    columnValue <- JR.get(this$stringUtil, "EMPTY_STRING")
                } else {
                    columnValue <- JR.send(Replace.jnew_2(JR.get(this$sqlStrings, "CLOSE_QUOTE"), this$ESCAPE_QUOTES), "jm_all_1", columnValue)
                }
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", columnValue))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (i < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "COMMA"))
                }
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
            set <- JR.send(whereKeyValuePairs, "jm_keySet_0")
            keyArray2 <- JR.send(set, "jm_toArray_0")
            size2 <- JR.alength(keyArray2)
            {
                i <- 0
                while (i < size2) {
                key <- JR.aget(keyArray2, i)
                value <- JR.send(whereKeyValuePairs, "jm_get_1", key)
                {
                    JR.send(stringBuffer, "jm_append_1", key)
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                    JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                    if (i < JR.i32(size2 - 1)) {
                        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                    }
                }
                    i <- JR.i32(i + 1)
                }
            }
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_UPDATE_WHERE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_UPDATE_WHERE, e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_updateWhere_2", AbSqlRow.jvm_updateWhere_2)

AbSqlRow.jvm_deleteWhere_2 <- function(this, key, value) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "DELETE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        JR.send(stringBuffer, "jm_append_1", key)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
        JR.send(stringBuffer, "jm_append_1", value)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
        jcaught1 <- tryCatch({
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_DELETE_WHERE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this$METHOD_DELETE_WHERE, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_deleteWhere_2", AbSqlRow.jvm_deleteWhere_2)

AbSqlRow.jvm_deleteWhere_1 <- function(this, keysAndValues) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "DELETE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        jcaught1 <- tryCatch({
            set <- JR.send(keysAndValues, "jm_keySet_0")
            keyArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                i <- 0
                while (i < size) {
                key <- JR.aget(keyArray, i)
                value <- JR.newString(JR.send(keysAndValues, "jm_get_1", key))
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (i < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                }
                    i <- JR.i32(i + 1)
                }
            }
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_DELETE_WHERE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this$METHOD_DELETE_WHERE, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_deleteWhere_1", AbSqlRow.jvm_deleteWhere_1)

AbSqlRow.jvm_insert_1 <- function(this, values) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "INSERT_INTO"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "VALUES"))
        jcaught1 <- tryCatch({
            {
                i <- 0
                while (i < JR.i32(JR.send(values, "jm_size_0") - 1)) {
                value <- JR.send(this, "jm_getValue_1", JR.send(values, "jm_get_1", i))
                value <- JR.send(Replace.jnew_2(JR.get(this$sqlStrings, "ESCAPE"), JR.get(this$sqlStrings, "DOUBLE_ESCAPE")), "jm_all_1", value)
                JR.send(stringBuffer, "jm_append_1", value)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SINGLE_QUOTE_COMMA_SEP"))
                    i <- JR.i32(i + 1)
                }
            }
            value <- JR.send(this, "jm_getValue_1", JR.send(values, "jm_get_1", JR.i32(JR.send(values, "jm_size_0") - 1)))
            value <- JR.send(Replace.jnew_2(JR.get(this$sqlStrings, "ESCAPE"), JR.get(this$sqlStrings, "DOUBLE_ESCAPE")), "jm_all_1", value)
            JR.send(stringBuffer, "jm_append_1", value)
            JR.send(stringBuffer, "jm_append_1", this$INSERT_END)
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_insert_1", AbSqlRow.jvm_insert_1)

AbSqlRow.jvm_getRow_1 <- function(this, keysAndValues) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        jcaught1 <- tryCatch({
            result <- NULL
            set <- JR.send(keysAndValues, "jm_keySet_0")
            keyArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                index <- 0
                while (index < size) {
                key <- JR.aget(keyArray, index)
                value <- JR.newString(JR.send(keysAndValues, "jm_get_1", key))
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (index < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            sqlStatement <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(sqlStatement)), this, this$METHOD_GET_ROW)
            }
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            resultSetMetaData <- JR.send(rset, "jm_getMetaData_0")
            while (JR.send(rset, "jm_next_0")) {
                result <- JR.send(this$stdUtil, "jm_createHashMap_0")
                columnCount <- JR.send(resultSetMetaData, "jm_getColumnCount_0")
                {
                    index <- 1
                    while (index <= columnCount) {
                    columnName <- JR.send(resultSetMetaData, "jm_getColumnName_1", index)
                    field <- JR.send(rset, "jm_getString_1", columnName)
                    JR.send(result, "jm_put_2", columnName, field)
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this$METHOD_GET_ROW)
                }
                return(result)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_putF_3", this$NO_RESULTS_IN_RESULT_SET, this, this$METHOD_GET_ROW)
            }
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_GET_ROW, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getRow_1", AbSqlRow.jvm_getRow_1)

AbSqlRow.jvm_getRows_1 <- function(this, keysAndValues) {
        return(JR.send(this, "jm_getRows_2", keysAndValues, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
}
JR.defineMethod(AbSqlRow.jclass, "jm_getRows_1", AbSqlRow.jvm_getRows_1)

AbSqlRow.jvm_getRows_2 <- function(this, keysAndValues, more) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        jcaught1 <- tryCatch({
            rows <- BasicArrayListD.jnew_0()
            set <- JR.send(keysAndValues, "jm_keySet_0")
            keyArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                index <- 0
                while (index < size) {
                key <- JR.aget(keyArray, index)
                value <- JR.newString(JR.send(keysAndValues, "jm_get_1", key))
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (index < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                }
                    index <- JR.i32(index + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(stringBuffer)), this, this$METHOD_GET_ROWS)
            }
            JR.send(stringBuffer, "jm_append_1", more)
            sqlStatement <- JR.toString(stringBuffer)
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            resultSetMetaData <- JR.send(rset, "jm_getMetaData_0")
            while (JR.send(rset, "jm_next_0")) {
                result <- JR.send(this$stdUtil, "jm_createHashMap_0")
                columnCount <- JR.send(resultSetMetaData, "jm_getColumnCount_0")
                {
                    index <- 1
                    while (index <= columnCount) {
                    columnName <- JR.send(resultSetMetaData, "jm_getColumnName_1", index)
                    field <- JR.send(rset, "jm_getString_1", columnName)
                    JR.send(result, "jm_put_2", columnName, field)
                        index <- JR.i32(index + 1)
                    }
                }
                resultAsString <- JR.toString(result)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$GET_ROW), JR.str(resultAsString)), this, this$METHOD_GET_ROWS)
                }
                JR.send(rows, "jm_add_1", result)
            }
            return(rows)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_GET_ROWS, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getRows_2", AbSqlRow.jvm_getRows_2)

AbSqlRow.jvm_getAllRows_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(stringBuffer)), this, this$METHOD_GET_ALL_ROWS)
            }
            rows <- BasicArrayListD.jnew_0()
            sqlStatement <- JR.toString(stringBuffer)
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            resultSetMetaData <- JR.send(rset, "jm_getMetaData_0")
            while (JR.send(rset, "jm_next_0")) {
                result <- JR.send(this$stdUtil, "jm_createHashMap_0")
                columnCount <- JR.send(resultSetMetaData, "jm_getColumnCount_0")
                {
                    index <- 1
                    while (index <= columnCount) {
                    columnName <- JR.send(resultSetMetaData, "jm_getColumnName_1", index)
                    field <- JR.send(rset, "jm_getString_1", columnName)
                    JR.send(result, "jm_put_2", columnName, field)
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ROW_VALUES_LABEL), JR.str(JR.toString(result))), this, this$METHOD_GET_ALL_ROWS)
                }
                JR.send(rows, "jm_add_1", result)
            }
            return(rows)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_GET_ALL_ROWS, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getAllRows_0", AbSqlRow.jvm_getAllRows_0)

AbSqlRow.jvm_getRowsWhereBetween_4 <- function(this, whereKeyValuePairs, betweenColumn, smallest, largest) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        jcaught1 <- tryCatch({
            rows <- BasicArrayListD.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
            set <- JR.send(whereKeyValuePairs, "jm_keySet_0")
            key <- NULL
            value <- NULL
            keyArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(keyArray)
            {
                index <- 0
                while (index < size) {
                key <- JR.aget(keyArray, index)
                value <- JR.send(whereKeyValuePairs, "jm_get_1", key)
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getValue_1", value))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                    index <- JR.i32(index + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", betweenColumn)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "MORE_THAN_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", smallest)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
            JR.send(stringBuffer, "jm_append_1", betweenColumn)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "LESS_THAN_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", largest)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            sqlStatement <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(sqlStatement)), this, this$METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            resultSetMetaData <- JR.send(rset, "jm_getMetaData_0")
            result <- NULL
            columnNames <- NULL
            columnCount <- 0
            columnName <- NULL
            field <- NULL
            while (JR.send(rset, "jm_next_0")) {
                result <- JR.send(this$stdUtil, "jm_createHashMap_0")
                columnNames <- BasicArrayListD.jnew_0()
                columnCount <- JR.send(resultSetMetaData, "jm_getColumnCount_0")
                {
                    index <- 1
                    while (index <= columnCount) {
                    columnName <- JR.send(resultSetMetaData, "jm_getColumnName_1", index)
                    field <- JR.send(rset, "jm_getString_1", columnName)
                    JR.send(result, "jm_put_2", columnName, field)
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this$METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                JR.send(rows, "jm_add_1", result)
            }
            return(rows)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_GET_ROWS_WHERE_BETWEEN, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getRowsWhereBetween_4", AbSqlRow.jvm_getRowsWhereBetween_4)

AbSqlRow.jvm_getRowsWhereBetween_3 <- function(this, betweenColumn, smallest, largest) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        jcaught1 <- tryCatch({
            rows <- BasicArrayListD.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
            JR.send(stringBuffer, "jm_append_1", betweenColumn)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "MORE_THAN_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", smallest)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
            JR.send(stringBuffer, "jm_append_1", betweenColumn)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "LESS_THAN_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", largest)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            sqlStatement <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(sqlStatement)), this, this$METHOD_GET_ROWS_WHERE_BETWEEN)
            }
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            resultSetMetaData <- JR.send(rset, "jm_getMetaData_0")
            columnName <- NULL
            field <- NULL
            result <- NULL
            columnNames <- NULL
            columnCount <- 0
            while (JR.send(rset, "jm_next_0")) {
                result <- JR.send(this$stdUtil, "jm_createHashMap_0")
                columnNames <- BasicArrayListD.jnew_0()
                columnCount <- JR.send(resultSetMetaData, "jm_getColumnCount_0")
                {
                    index <- 1
                    while (index <= columnCount) {
                    columnName <- JR.send(resultSetMetaData, "jm_getColumnName_1", index)
                    field <- JR.send(rset, "jm_getString_1", columnName)
                    JR.send(result, "jm_put_2", columnName, field)
                        index <- JR.i32(index + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$ROW_VALUE_LABEL), JR.str(JR.toString(result))), this, this$METHOD_GET_ROWS_WHERE_BETWEEN)
                }
                JR.send(rows, "jm_add_1", result)
            }
            return(rows)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.i32(this$FAILED_SQL_STATEMENT + stringBuffer), this, this$METHOD_GET_ROWS_WHERE_BETWEEN, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlRow.jclass, "jm_getRowsWhereBetween_3", AbSqlRow.jvm_getRowsWhereBetween_3)



