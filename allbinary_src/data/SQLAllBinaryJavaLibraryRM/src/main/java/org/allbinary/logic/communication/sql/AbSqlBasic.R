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

AbSqlBasic.jclass <- JR.newClass("AbSqlBasic", function() JObject.jclass, function() list(),
    list(logUtil = NULL, sqlConnectionPool = NULL, databaseConnectionInfoInterface = NULL, connectAttemptCounter = 0, conn = NULL, stringUtil = NULL, commonStrings = NULL, commonSeps = NULL, stdUtil = NULL, sqlTypeStrings = NULL, sqlStrings = NULL, INSERT = NULL, UPDATE = NULL, FAILED_SQL_STATEMENT = NULL, SUCCESS_SQL_STATEMENT = NULL, METHOD_EXECUTED_SQL_STATEMENT = NULL, METHOD_CREATE = NULL, DATABASE_CREATED_LABEL = NULL, DATABASE_CREATION_FAILED_LABEL = NULL, SQL_CONNECTION_FAILED = NULL, SQL_CONNECTION_RETRYING = NULL, SQL_CONNECTION_RETRY = NULL, METHOD_CREATE_CONNECTION = NULL, METHOD_INITIALIZE = NULL, LOAD_JDBC_DRIVER_FAILED_LABEL = NULL), FALSE)
AbSqlBasic.jclinitDone <- FALSE
AbSqlBasic.jclinit <- function() {
    if (!AbSqlBasic.jclinitDone) {
        AbSqlBasic.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlBasic.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$sqlConnectionPool <- SqlConnectionPool.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$stringUtil <- StringUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$stdUtil <- StdUtil.jm_getInstance_0()
    this$sqlTypeStrings <- SqlTypeStrings.jm_getInstance_0()
    this$sqlStrings <- SqlStrings.jm_getInstance_0()
    this$INSERT <- "insert"
    this$UPDATE <- "update"
    this$FAILED_SQL_STATEMENT <- "Failed\nSQL Statement: "
    this$SUCCESS_SQL_STATEMENT <- "Success\nSQL Statement: "
    this$METHOD_EXECUTED_SQL_STATEMENT <- "executedSQLStatement"
    this$METHOD_CREATE <- "create"
    this$DATABASE_CREATED_LABEL <- "Database Created: "
    this$DATABASE_CREATION_FAILED_LABEL <- "Database Creation Failed: "
    this$SQL_CONNECTION_FAILED <- "SQL Connection Failed"
    this$SQL_CONNECTION_RETRYING <- "SQL Connection Retrying"
    this$SQL_CONNECTION_RETRY <- "SQL Connection Retry"
    this$METHOD_CREATE_CONNECTION <- "createConnection()"
    this$METHOD_INITIALIZE <- "initialize"
    this$LOAD_JDBC_DRIVER_FAILED_LABEL <- "Load JDBC Driver Failed: "
    invisible(NULL)
}

AbSqlBasic.jinit_1 <- function(this, databaseConnectionInfoInterface) {
    JObject.jinit_0(this)
    AbSqlBasic.jfields(this)
        this$databaseConnectionInfoInterface <- databaseConnectionInfoInterface
        this$connectAttemptCounter <- 0
        this$conn <- NULL
    invisible(this)
}
AbSqlBasic.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlBasic.jclass); AbSqlBasic.jinit_1(this, jp1); this }

AbSqlBasic.jvm_executeSQLStatement_1 <- function(this, statement) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_initialize_0")
            stmt <- JR.send(this$conn, "jm_createStatement_0")
            JR.send(stmt, "jm_execute_1", statement)
            rset <- JR.send(stmt, "jm_getResultSet_0")
            JR.send(stmt, "jm_close_0")
            tempConnection <- this$conn
            this$conn <- NULL
            JR.send(this$sqlConnectionPool, "jm_add_2", JR.send(JR.send(this, "jm_getDatabaseConnectionInfoInterface_0"), "jm_getUrl_0"), tempConnection)
            return(rset)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, SQLException.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(statement)), this, this$METHOD_EXECUTED_SQL_STATEMENT, e)
            }
            JR.send(this$conn, "jm_close_0")
            this$conn <- NULL
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBasic.jclass, "jm_executeSQLStatement_1", AbSqlBasic.jvm_executeSQLStatement_1)

AbSqlBasic.jvm_create_1 <- function(this, databaseName) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_executeSQLStatement_1", JR.concat(JR.str(JR.get(this$sqlStrings, "CREATE_DATABASE")), JR.str(databaseName)))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$DATABASE_CREATED_LABEL), JR.str(databaseName)), this, this$METHOD_CREATE)
            }
            return(JR.concat(JR.str(databaseName), JR.str(JR.get(this$sqlStrings, "CREATE_RETURN"))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$DATABASE_CREATION_FAILED_LABEL), JR.str(databaseName)), this, this$METHOD_CREATE, e)
            }
            return(JR.concat(JR.str(this$DATABASE_CREATION_FAILED_LABEL), JR.str(databaseName)))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBasic.jclass, "jm_create_1", AbSqlBasic.jvm_create_1)

AbSqlBasic.jvm_createConnection_0 <- function(this) {
        jcaught1 <- tryCatch({
            this$conn <- JR.send(this$sqlConnectionPool, "jm_get_1", JR.send(JR.send(this, "jm_getDatabaseConnectionInfoInterface_0"), "jm_getUrl_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, SQLException.jclass)) {
                se <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", this$SQL_CONNECTION_RETRYING, this, this$METHOD_CREATE_CONNECTION, se)
            }
            jcaught2 <- tryCatch({
                JR.send(Thread.jm_currentThread_0(), "jm_sleep_1", 2000)
                if (this$connectAttemptCounter < 10) {
                    this$connectAttemptCounter <- JR.i32(this$connectAttemptCounter + 1)
                    JR.send(this, "jm_initialize_0")
                }
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught2)) {
                if (JR.instanceOf(jcaught2, Exception.jclass)) {
                    e <- jcaught2
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                    JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$SQL_CONNECTION_RETRY), JR.str(JR.send(se, "jm_getMessage_0"))), this, this$METHOD_CREATE_CONNECTION, e)
                }
                } else JR.throw(jcaught2)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBasic.jclass, "jm_createConnection_0", AbSqlBasic.jvm_createConnection_0)

AbSqlBasic.jvm_initialize_0 <- function(this) {
        jcaught1 <- tryCatch({
            {
                jcaught2 <- tryCatch({
                    loader <- JR.send(Thread.jm_currentThread_0(), "jm_getContextClassLoader_0")
                    jdbcDriverClass <- JR.send(loader, "jm_loadClass_1", JR.send(JR.send(this, "jm_getDatabaseConnectionInfoInterface_0"), "jm_getJdbcDriver_0"))
                    JR.send(jdbcDriverClass, "jm_newInstance_0")
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught2)) {
                    if (JR.instanceOf(jcaught2, Exception.jclass)) {
                        e <- jcaught2
                    if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                        JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$LOAD_JDBC_DRIVER_FAILED_LABEL), JR.str(JR.send(JR.send(this, "jm_getDatabaseConnectionInfoInterface_0"), "jm_getJdbcDriver_0"))), this, this$METHOD_INITIALIZE, e)
                    }
                    } else JR.throw(jcaught2)
                }
            }
            JR.send(this, "jm_createConnection_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                se <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", this$SQL_CONNECTION_FAILED, this, this$METHOD_INITIALIZE, se)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBasic.jclass, "jm_initialize_0", AbSqlBasic.jvm_initialize_0)

AbSqlBasic.jvm_getDatabaseConnectionInfoInterface_0 <- function(this) {
        return(this$databaseConnectionInfoInterface)
}
JR.defineMethod(AbSqlBasic.jclass, "jm_getDatabaseConnectionInfoInterface_0", AbSqlBasic.jvm_getDatabaseConnectionInfoInterface_0)

AbSqlBasic.jvm_setDatabaseConnectionInfoInterface_1 <- function(this, databaseConnectionInfoInterface) {
        this$databaseConnectionInfoInterface <- databaseConnectionInfoInterface
}
JR.defineMethod(AbSqlBasic.jclass, "jm_setDatabaseConnectionInfoInterface_1", AbSqlBasic.jvm_setDatabaseConnectionInfoInterface_1)



