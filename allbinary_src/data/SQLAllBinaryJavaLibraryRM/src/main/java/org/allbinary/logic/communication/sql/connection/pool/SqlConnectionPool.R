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
# package org.allbinary.logic.communication.sql.connection.pool

SqlConnectionPool.jclass <- JR.newClass("SqlConnectionPool", function() JObject.jclass, function() list(),
    list(logUtil = NULL, stdUtil = NULL, connectionHashMap = NULL, FIRST_NEW_CONNECTION_CREATED = NULL, FIRST = NULL, NEW_CONNECTION_FOR = NULL, CREATED = NULL, NUMBER_OF_SQL_CONNECTIONS_FOR = NULL, NUMBER_OF_SQL_CONNECTION_VECTORS = NULL, IS = NULL, CONNECTION_ALLREADY_CLOSED = NULL, METHOD_GET = NULL, METHOD_ADD = NULL), FALSE)
SqlConnectionPool.jcell_instance <- NULL
SqlConnectionPool.jclinitDone <- FALSE
SqlConnectionPool.jclinit <- function() {
    if (!SqlConnectionPool.jclinitDone) {
        SqlConnectionPool.jclinitDone <<- TRUE
        SqlConnectionPool.jcell_instance <<- SqlConnectionPool.jnew_0()
    }
    invisible(NULL)
}
SqlConnectionPool.jstatic_instance <- function() { SqlConnectionPool.jclinit(); SqlConnectionPool.jcell_instance }
SqlConnectionPool.jsetstatic_instance <- function(jvalue) { SqlConnectionPool.jclinit(); SqlConnectionPool.jcell_instance <<- jvalue; invisible(jvalue) }

SqlConnectionPool.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stdUtil <- StdUtil.jm_getInstance_0()
    this$connectionHashMap <- NULL
    this$FIRST_NEW_CONNECTION_CREATED <- "First New Connection Created: "
    this$FIRST <- "First "
    this$NEW_CONNECTION_FOR <- "New Connection For "
    this$CREATED <- " Created"
    this$NUMBER_OF_SQL_CONNECTIONS_FOR <- "Number Of Sql Connections for: "
    this$NUMBER_OF_SQL_CONNECTION_VECTORS <- "Number Of Sql Connection Vectors: "
    this$IS <- " is "
    this$CONNECTION_ALLREADY_CLOSED <- "Connection AllReady Closed"
    this$METHOD_GET <- "get()"
    this$METHOD_ADD <- "add()"
    invisible(NULL)
}

SqlConnectionPool.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SqlConnectionPool.jfields(this)
    invisible(this)
}
SqlConnectionPool.jnew_0 <- function() { this <- JR.newObject(SqlConnectionPool.jclass); SqlConnectionPool.jinit_0(this); this }

SqlConnectionPool.jm_getInstance_0 <- function() {
        return(SqlConnectionPool.jstatic_instance())
}

SqlConnectionPool.jvm_get_1 <- function(this, url) {
        if (is.null(this$connectionHashMap)) {
            this$connectionHashMap <- JR.send(this$stdUtil, "jm_createHashMap_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$FIRST_NEW_CONNECTION_CREATED), JR.str(url)), this, this$METHOD_GET)
            }
            return(DriverManager.jm_getConnection_1(url))
        } else {
            connectionVector <- JR.send(this$connectionHashMap, "jm_get_1", url)
            if (is.null(connectionVector)) {
                connectionVector <- BasicArrayListD.jnew_0()
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
                    stringBuffer <- StringMaker.jnew_0()
                    JR.send(stringBuffer, "jm_append_1", this$FIRST)
                    JR.send(stringBuffer, "jm_append_1", this$NEW_CONNECTION_FOR)
                    JR.send(stringBuffer, "jm_append_1", url)
                    JR.send(stringBuffer, "jm_append_1", this$CREATED)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET)
                }
                return(DriverManager.jm_getConnection_1(url))
            } else if (JR.send(connectionVector, "jm_size_0") == 0) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$NEW_CONNECTION_FOR), "jm_append_1", url), "jm_append_1", this$CREATED)), this, this$METHOD_GET)
                }
                return(DriverManager.jm_getConnection_1(url))
            } else {
                stringBuffer <- StringMaker.jnew_0()
                size <- JR.send(connectionVector, "jm_size_0")
                {
                    i <- 0
                    while (i < size) {
                    sqlConnection <- JR.send(connectionVector, "jm_get_1", i)
                    if (!JR.send(sqlConnection, "jm_isClosed_0")) {
                        JR.send(connectionVector, "jm_remove_1", sqlConnection)
                        JR.send(this$connectionHashMap, "jm_put_2", url, connectionVector)
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
                            JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                            JR.send(stringBuffer, "jm_append_1", this$NUMBER_OF_SQL_CONNECTIONS_FOR)
                            JR.send(stringBuffer, "jm_append_1", url)
                            JR.send(stringBuffer, "jm_append_1", this$IS)
                            JR.send(stringBuffer, "jm_appendint_1", JR.send(connectionVector, "jm_size_0"))
                            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$NUMBER_OF_SQL_CONNECTION_VECTORS), JR.str(JR.send(this$connectionHashMap, "jm_size_0"))), this, this$METHOD_GET)
                            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET)
                        }
                        return(sqlConnection)
                    }
                        i <- JR.i32(i + 1)
                    }
                }
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$NEW_CONNECTION_FOR)
            JR.send(stringBuffer, "jm_append_1", url)
            JR.send(stringBuffer, "jm_append_1", this$CREATED)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET)
        }
        return(DriverManager.jm_getConnection_1(url))
}
JR.defineMethod(SqlConnectionPool.jclass, "jm_get_1", SqlConnectionPool.jvm_get_1)

SqlConnectionPool.jvm_add_2 <- function(this, url, sqlConnection) {
        if (!JR.send(sqlConnection, "jm_isClosed_0")) {
            connectionVector <- NULL
            if (is.null(this$connectionHashMap)) {
                this$connectionHashMap <- JR.send(this$stdUtil, "jm_createHashMap_0")
                connectionVector <- BasicArrayListD.jnew_0()
                JR.send(connectionVector, "jm_add_1", sqlConnection)
            } else {
                connectionVector <- JR.send(this$connectionHashMap, "jm_get_1", url)
                if (is.null(connectionVector)) {
                    connectionVector <- BasicArrayListD.jnew_0()
                }
                JR.send(connectionVector, "jm_add_1", sqlConnection)
                JR.send(this$connectionHashMap, "jm_put_2", url, connectionVector)
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", this$NUMBER_OF_SQL_CONNECTIONS_FOR)
                JR.send(stringBuffer, "jm_append_1", url)
                JR.send(stringBuffer, "jm_append_1", this$IS)
                JR.send(stringBuffer, "jm_appendint_1", JR.send(connectionVector, "jm_size_0"))
                JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$NUMBER_OF_SQL_CONNECTION_VECTORS), JR.str(JR.send(this$connectionHashMap, "jm_size_0"))), this, this$METHOD_ADD)
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_ADD)
            }
        }
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGPOOL"))) {
            JR.send(this$logUtil, "jm_putF_3", this$CONNECTION_ALLREADY_CLOSED, this, this$METHOD_ADD)
        }
}
JR.defineMethod(SqlConnectionPool.jclass, "jm_add_2", SqlConnectionPool.jvm_add_2)



