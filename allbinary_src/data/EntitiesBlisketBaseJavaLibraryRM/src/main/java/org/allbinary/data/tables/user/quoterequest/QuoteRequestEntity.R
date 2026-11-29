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
# package org.allbinary.data.tables.user.quoterequest

QuoteRequestEntity.jclass <- JR.newClass("QuoteRequestEntity", function() AbSqlBean.jclass, function() list(QuoteRequestEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
QuoteRequestEntity.jclinitDone <- FALSE
QuoteRequestEntity.jclinit <- function() {
    if (!QuoteRequestEntity.jclinitDone) {
        QuoteRequestEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

QuoteRequestEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "quoterequest"
    invisible(NULL)
}

QuoteRequestEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        QuoteRequestEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
QuoteRequestEntity.jnew_0 <- function() { this <- JR.newObject(QuoteRequestEntity.jclass); QuoteRequestEntity.jinit_0(this); this }

QuoteRequestEntity.jvm_insert_1 <- function(this, values) {
        jcaught1 <- tryCatch({
            JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, this$INSERT)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, this$INSERT, e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_insert_1", QuoteRequestEntity.jvm_insert_1)

QuoteRequestEntity.jvm_get_2 <- function(this, userName, id) {
        row <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(row, "jm_put_2", UserData.jstatic_USERNAME(), userName)
        JR.send(row, "jm_put_2", JR.get(QuoteRequestData.jm_getInstance_0(), "ID"), JR.str(id))
        quoteRequestHashMap <- JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_getRow_1", row)
        if (!is.null(quoteRequestHashMap)) {
            return(QuoteRequest.jnew_1(quoteRequestHashMap))
        } else {
            return(NULL)
        }
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_get_2", QuoteRequestEntity.jvm_get_2)

QuoteRequestEntity.jvm_getIds_1 <- function(this, userName) {
        return(JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_getColumnWhere_3", JR.get(QuoteRequestData.jm_getInstance_0(), "ID"), UserData.jstatic_USERNAME(), userName))
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_getIds_1", QuoteRequestEntity.jvm_getIds_1)

QuoteRequestEntity.jvm_deleteWhere_2 <- function(this, key, value) {
        jcaught1 <- tryCatch({
            JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_deleteWhere_2", key, value)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "deleteWhere")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "deleteWhere", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_deleteWhere_2", QuoteRequestEntity.jvm_deleteWhere_2)

QuoteRequestEntity.jvm_createTableStatement_0 <- function(this) {
        quoteRequestData <- QuoteRequestData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "ID")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", UserData.jstatic_USERNAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "PROJECT_INFO"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "CUSTOMER_COMMENTS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "BUDGET"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "TIMEFRAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "COMMENTS"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.get(quoteRequestData, "ID"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_createTableStatement_0", QuoteRequestEntity.jvm_createTableStatement_0)

QuoteRequestEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_createTable_0", QuoteRequestEntity.jvm_createTable_0)

QuoteRequestEntity.jvm_dropTable_0 <- function(this) {
        result <- JR.newString(JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_dropTable_0"))
        return(result)
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_dropTable_0", QuoteRequestEntity.jvm_dropTable_0)

QuoteRequestEntity.jvm_update_2 <- function(this, userName, updatedValues) {
        JR.sendSuper(QuoteRequestEntity.jclass, this, "jm_updateWhere_3", UserData.jstatic_USERNAME(), userName, updatedValues)
}
JR.defineMethod(QuoteRequestEntity.jclass, "jm_update_2", QuoteRequestEntity.jvm_update_2)



