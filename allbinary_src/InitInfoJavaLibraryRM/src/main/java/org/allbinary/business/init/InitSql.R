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
# package org.allbinary.business.init

InitSql.jclass <- JR.newClass("InitSql", function() JObject.jclass, function() list(),
    list(stringUtil = NULL, commonSeps = NULL, sqlTypeStrings = NULL, sqlStrings = NULL, stdUtil = NULL, INSERT = NULL, UPDATE = NULL, databaseConnectionInfoInterface = NULL, userid = NULL, password = NULL, tableName = NULL, conn = NULL, useridAndPassword = FALSE, SUCCESS_SQL_STATEMENT = NULL, FAILED_SQL_STATEMENT = NULL, INIT_SQL = NULL, commonStrings = NULL, EQUAL_QUOTE = NULL, METHOD_GET_ROW = NULL, METHOD_UPDATE_WHERE = NULL, ROW_VALUE_LABEL = NULL, NO_RESULTS_IN_RESULT_SET = NULL, INSERT_END = NULL), FALSE)
InitSql.jclinitDone <- FALSE
InitSql.jclinit <- function() {
    if (!InitSql.jclinitDone) {
        InitSql.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitSql.jfields <- function(this) {
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$sqlTypeStrings <- SqlTypeStrings.jm_getInstance_0()
    this$sqlStrings <- SqlStrings.jm_getInstance_0()
    this$stdUtil <- StdUtil.jm_getInstance_0()
    this$INSERT <- "insert"
    this$UPDATE <- "update"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$SUCCESS_SQL_STATEMENT <- "Success\nSQL Statement: "
    this$FAILED_SQL_STATEMENT <- "Failed\nSQL Statement: "
    this$INIT_SQL <- "InitSql"
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$EQUAL_QUOTE <- "=\""
    this$METHOD_GET_ROW <- "getRow()"
    this$METHOD_UPDATE_WHERE <- "updateWhere()"
    this$ROW_VALUE_LABEL <- "Row Value: "
    this$NO_RESULTS_IN_RESULT_SET <- "No Results in ResultSet"
    this$INSERT_END <- "')"
    invisible(NULL)
}

InitSql.jinit_1 <- function(this, databaseConnectionInfoInterface) {
    JObject.jinit_0(this)
    InitSql.jfields(this)
        JR.send(this, "jm_setDatabaseConnectionInfoInterface_1", databaseConnectionInfoInterface)
    invisible(this)
}
InitSql.jnew_1 <- function(jp1) { this <- JR.newObject(InitSql.jclass); InitSql.jinit_1(this, jp1); this }

InitSql.jvm_setTable_1 <- function(this, tableName) {
        this$tableName <- tableName
}
JR.defineMethod(InitSql.jclass, "jm_setTable_1", InitSql.jvm_setTable_1)

InitSql.jvm_setDatabaseConnectionInfoInterface_1 <- function(this, databaseConnectionInfoInterface) {
        this$databaseConnectionInfoInterface <- databaseConnectionInfoInterface
}
JR.defineMethod(InitSql.jclass, "jm_setDatabaseConnectionInfoInterface_1", InitSql.jvm_setDatabaseConnectionInfoInterface_1)

InitSql.jvm_createTable_1 <- function(this, tableData) {
        jcaught1 <- tryCatch({
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Creating Table: ")
            JR.send(stringBuffer, "jm_append_1", tableData)
            PreLogUtil.jm_put_3(JR.toString(stringBuffer), this$INIT_SQL, "createTable()")
            JR.send(this, "jm_executeSQLStatement_1", tableData)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "createTable()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_createTable_1", InitSql.jvm_createTable_1)

InitSql.jvm_dropTable_0 <- function(this) {
        sqlStatement <- JR.concat(JR.str(JR.get(this$sqlStrings, "DROP_TABLE")), JR.str(this$tableName))
        jcaught1 <- tryCatch({
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            return(TRUE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "dropTables()", e)
            }
            return(FALSE)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_dropTable_0", InitSql.jvm_dropTable_0)

InitSql.jvm_getRow_1 <- function(this, keysAndValues) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT_ALL_FROM"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        jcaught1 <- tryCatch({
            result <- NULL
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
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                PreLogUtil.jm_put_3(JR.concat(JR.str(JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL")), JR.str(sqlStatement)), this$INIT_SQL, this$METHOD_GET_ROW)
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
                    PreLogUtil.jm_put_3(JR.concat(JR.str(this$ROW_VALUE_LABEL), JR.str(JR.toString(result))), this$INIT_SQL, this$METHOD_GET_ROW)
                }
                return(result)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_put_3(this$NO_RESULTS_IN_RESULT_SET, this$INIT_SQL, this$METHOD_GET_ROW)
            }
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this$INIT_SQL, this$METHOD_GET_ROW, e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_getRow_1", InitSql.jvm_getRow_1)

InitSql.jvm_updateWhere_3 <- function(this, key, value, updatedKeyValuePairs) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "UPDATE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SET"))
        jcaught1 <- tryCatch({
            columnArray <- JR.send(JR.send(updatedKeyValuePairs, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(columnArray)
            {
                i <- 0
                while (i < size) {
                columnName <- JR.toString(JR.aget(columnArray, i))
                JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
                JR.send(stringBuffer, "jm_append_1", columnName)
                JR.send(stringBuffer, "jm_append_1", this$EQUAL_QUOTE)
                columnValue <- JR.send(updatedKeyValuePairs, "jm_get_1", columnName)
                if (is.null(columnValue)) {
                    columnValue <- JR.get(this$stringUtil, "EMPTY_STRING")
                } else {
                    invisible(NULL)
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
                PreLogUtil.jm_put_3(JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this$INIT_SQL, this$METHOD_UPDATE_WHERE)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(stringBuffer)), this$INIT_SQL, this$METHOD_UPDATE_WHERE, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_updateWhere_3", InitSql.jvm_updateWhere_3)

InitSql.jvm_insert_1 <- function(this, values) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "INSERT_INTO"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "VALUES"))
        jcaught1 <- tryCatch({
            size <- JR.send(values, "jm_size_0")
            {
                i <- 0
                while (i < JR.i32(size - 1)) {
                value <- JR.send(this, "jm_getValue_1", JR.send(values, "jm_get_1", i))
                JR.send(stringBuffer, "jm_append_1", value)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SINGLE_QUOTE_COMMA_SEP"))
                    i <- JR.i32(i + 1)
                }
            }
            value <- JR.send(this, "jm_getValue_1", JR.send(values, "jm_get_1", JR.i32(JR.send(values, "jm_size_0") - 1)))
            JR.send(stringBuffer, "jm_append_1", value)
            JR.send(stringBuffer, "jm_append_1", this$INSERT_END)
            sqlStatement <- JR.toString(stringBuffer)
            JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                PreLogUtil.jm_put_3(JR.concat(JR.str(this$SUCCESS_SQL_STATEMENT), JR.str(sqlStatement)), this$INIT_SQL, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(JR.toString(stringBuffer))), this$INIT_SQL, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_insert_1", InitSql.jvm_insert_1)

InitSql.jvm_getValue_1 <- function(this, value) {
        if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", value)) {
            return(JR.get(this$stringUtil, "EMPTY_STRING"))
        } else {
            return(value)
        }
}
JR.defineMethod(InitSql.jclass, "jm_getValue_1", InitSql.jvm_getValue_1)

InitSql.jvm_executeSQLStatement_1 <- function(this, statement) {
        jcaught1 <- tryCatch({
            if (is.null(this$conn)) {
                JR.send(this, "jm_initialize_0")
            }
            stmt <- JR.send(this$conn, "jm_createStatement_0")
            JR.send(stmt, "jm_execute_1", statement)
            rset <- JR.send(stmt, "jm_getResultSet_0")
            JR.send(stmt, "jm_close_0")
            return(rset)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, SQLException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "executeSQLStatement()", e)
            }
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "executeSQLStatement()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_executeSQLStatement_1", InitSql.jvm_executeSQLStatement_1)

InitSql.jvm_createConnection_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (this$useridAndPassword == TRUE) {
                this$conn <- DriverManager.jm_getConnection_3(JR.send(this$databaseConnectionInfoInterface, "jm_getUrl_0"), this$userid, this$password)
            } else {
                this$conn <- DriverManager.jm_getConnection_1(JR.send(this$databaseConnectionInfoInterface, "jm_getUrl_0"))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, SQLException.jclass)) {
                se <- jcaught1
            PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "createConnection()", se)
            JR.throw(se)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_createConnection_0", InitSql.jvm_createConnection_0)

InitSql.jvm_initialize_0 <- function(this) {
        jcaught1 <- tryCatch({
            jcaught2 <- tryCatch({
                jdbcDriver <- JR.send(this$databaseConnectionInfoInterface, "jm_getJdbcDriver_0")
                PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Loading DbConnnectionInfo: "), "jm_append_1", JR.className(this$databaseConnectionInfoInterface)), "jm_append_1", " Driver: "), "jm_append_1", jdbcDriver)), this$INIT_SQL, "initialize()")
                JR.send(Class.jm_forName_1(jdbcDriver), "jm_newInstance_0")
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                    PreLogUtil.jm_putOE_4(JR.concat("LoadDriver Failed: ", JR.str(JR.send(this$databaseConnectionInfoInterface, "jm_getJdbcDriver_0"))), this$INIT_SQL, "initialize()", e)
                }
                JR.throw(e)
                } else JR.throw(jcaught2)
            }
            if (is.null(this$userid) && is.null(this$password)) {
                this$useridAndPassword <- TRUE
            }
            JR.send(this, "jm_createConnection_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                se <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                PreLogUtil.jm_putOE_4(JR.get(this$commonStrings, "EXCEPTION"), this$INIT_SQL, "initialize()", se)
            }
            JR.throw(se)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(InitSql.jclass, "jm_initialize_0", InitSql.jvm_initialize_0)

InitSql.jvm_getDatabaseConnectionInfoInterface_0 <- function(this) {
        return(this$databaseConnectionInfoInterface)
}
JR.defineMethod(InitSql.jclass, "jm_getDatabaseConnectionInfoInterface_0", InitSql.jvm_getDatabaseConnectionInfoInterface_0)



