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

AbSqlBean.jclass <- JR.newClass("AbSqlBean", function() AbSqlRow.jclass, function() list(),
    list(logUtil = NULL, METHOD_GET_FIELD = NULL, METHOD_IS_SUBSET_OF_ENTRY = NULL), FALSE)
AbSqlBean.jclinitDone <- FALSE
AbSqlBean.jclinit <- function() {
    if (!AbSqlBean.jclinitDone) {
        AbSqlBean.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbSqlBean.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$METHOD_GET_FIELD <- "getField"
    this$METHOD_IS_SUBSET_OF_ENTRY <- "isSubsetOfEntry"
    invisible(NULL)
}

AbSqlBean.jinit_1 <- function(this, databaseConnectionInfoInterface) {
        AbSqlRow.jinit_1(this, databaseConnectionInfoInterface)
        AbSqlBean.jfields(this)
    invisible(this)
}
AbSqlBean.jnew_1 <- function(jp1) { this <- JR.newObject(AbSqlBean.jclass); AbSqlBean.jinit_1(this, jp1); this }

AbSqlBean.jvm_getField_3 <- function(this, key, value, requestedField) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        JR.send(stringBuffer, "jm_append_1", requestedField)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        JR.send(stringBuffer, "jm_append_1", key)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
        JR.send(stringBuffer, "jm_append_1", value)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
        sqlStatement <- JR.toString(stringBuffer)
        jcaught1 <- tryCatch({
            field <- JR.get(this$stringUtil, "EMPTY_STRING")
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            while (JR.send(rset, "jm_next_0")) {
                field <- JR.send(rset, "jm_getString_1", requestedField)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL"))
                    JR.send(stringBuffer, "jm_append_1", sqlStatement)
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FIELD_VALUE"))
                    JR.send(stringBuffer, "jm_append_1", field)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET_FIELD)
                }
                return(field)
            }
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_GET_FIELD, e)
            }
            return(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBean.jclass, "jm_getField_3", AbSqlBean.jvm_getField_3)

AbSqlBean.jvm_getField_2 <- function(this, keysAndValues, requestedField) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        JR.send(stringBuffer, "jm_append_1", requestedField)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
        jcaught1 <- tryCatch({
            field <- JR.get(this$stringUtil, "EMPTY_STRING")
            set <- JR.send(keysAndValues, "jm_keySet_0")
            keyArray <- JR.send(set, "jm_toArray_0")
            size <- JR.alength(keyArray)
            key <- NULL
            value <- NULL
            {
                i <- 0
                while (i < size) {
                key <- JR.aget(keyArray, i)
                value <- JR.newString(JR.send(keysAndValues, "jm_get_1", key))
                JR.send(stringBuffer, "jm_append_1", key)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
                JR.send(stringBuffer, "jm_append_1", value)
                JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
                if (i < JR.i32(size - 1)) {
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "AND"))
                }
                    i <- JR.i32(i + 1)
                }
            }
            sqlStatement <- JR.toString(stringBuffer)
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            while (JR.send(rset, "jm_next_0")) {
                field <- JR.send(rset, "jm_getString_1", requestedField)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SQL_STATEMENT_LABEL"))
                    JR.send(stringBuffer, "jm_append_1", sqlStatement)
                    JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FIELD_VALUE"))
                    JR.send(stringBuffer, "jm_append_1", field)
                    JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$METHOD_GET_FIELD)
                }
                return(field)
            }
            return(NULL)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            sqlStatement <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_GET_FIELD, e)
            }
            return(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBean.jclass, "jm_getField_2", AbSqlBean.jvm_getField_2)

AbSqlBean.jvm_isSubsetOfEntry_3 <- function(this, key, value, columnsAndValues) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "SELECT"))
        jcaught1 <- tryCatch({
            keyArray <- JR.send(JR.send(columnsAndValues, "jm_keySet_0"), "jm_toArray_0")
            size <- JR.alength(keyArray)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
            JR.send(stringBuffer, "jm_append_1", key)
            {
                i <- 0
                while (i < size) {
                JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
                JR.send(stringBuffer, "jm_append_1", JR.toString(JR.aget(keyArray, i)))
                    i <- JR.i32(i + 1)
                }
            }
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "FROM"))
            JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTableName_0"))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "WHERE"))
            JR.send(stringBuffer, "jm_append_1", key)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "EQUAL_QUOTE"))
            JR.send(stringBuffer, "jm_append_1", value)
            JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CLOSE_QUOTE"))
            sqlStatement <- JR.toString(stringBuffer)
            rset <- JR.send(this, "jm_executeSQLStatement_1", sqlStatement)
            columnName <- NULL
            field <- NULL
            while (JR.send(rset, "jm_next_0")) {
                keyArray2 <- JR.send(JR.send(columnsAndValues, "jm_keySet_0"), "jm_toArray_0")
                size2 <- JR.alength(keyArray2)
                {
                    i <- 0
                    while (i < size2) {
                    columnName <- JR.toString(JR.aget(keyArray2, i))
                    field <- JR.toString(JR.send(rset, "jm_getObject_1", columnName))
                    if (JR.compareTo(field, JR.send(columnsAndValues, "jm_get_1", columnName)) != 0) {
                        return(GLOBALS2.jstatic_NOTASUBSET())
                    }
                        i <- JR.i32(i + 1)
                    }
                }
            }
            if (!JR.same(JR.send(rset, "jm_getRow_0"), 1)) {
                return(GLOBALS2.jstatic_NOTASUBSET())
            } else {
                return(GLOBALS2.jstatic_ISASUBSET())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            sqlStatement <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)), this, this$METHOD_IS_SUBSET_OF_ENTRY, e)
            }
            return(JR.concat(JR.str(this$FAILED_SQL_STATEMENT), JR.str(sqlStatement)))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(AbSqlBean.jclass, "jm_isSubsetOfEntry_3", AbSqlBean.jvm_isSubsetOfEntry_3)



