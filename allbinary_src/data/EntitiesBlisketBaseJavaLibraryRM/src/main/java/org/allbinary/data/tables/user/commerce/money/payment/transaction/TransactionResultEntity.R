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
# package org.allbinary.data.tables.user.commerce.money.payment.transaction

TransactionResultEntity.jclass <- JR.newClass("TransactionResultEntity", function() AbSqlBean.jclass, function() list(TransactionResultEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
TransactionResultEntity.jclinitDone <- FALSE
TransactionResultEntity.jclinit <- function() {
    if (!TransactionResultEntity.jclinitDone) {
        TransactionResultEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransactionResultEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "vresults"
    invisible(NULL)
}

TransactionResultEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        TransactionResultEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
TransactionResultEntity.jnew_0 <- function() { this <- JR.newObject(TransactionResultEntity.jclass); TransactionResultEntity.jinit_0(this); this }

TransactionResultEntity.jvm_remove_2 <- function(this, userName, orderNumber) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", OrderData.jstatic_ID(), orderNumber)
            JR.send(whereHashMap, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            JR.sendSuper(TransactionResultEntity.jclass, this, "jm_deleteWhere_1", whereHashMap)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "remove")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "remove", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_remove_2", TransactionResultEntity.jvm_remove_2)

TransactionResultEntity.jvm_add_3 <- function(this, userName, orderNumber, transactionResultInterface) {
        jcaught1 <- tryCatch({
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", orderNumber)
            JR.send(values, "jm_add_1", userName)
            JR.send(values, "jm_addAllList_1", JR.send(transactionResultInterface, "jm_getValues_0"))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.toString(JR.send(calendar, "jm_getTimeInMillis_0"))
            JR.send(values, "jm_add_1", time)
            JR.send(values, "jm_add_1", time)
            JR.sendSuper(TransactionResultEntity.jclass, this, "jm_insert_1", values)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "add")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "add", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_add_3", TransactionResultEntity.jvm_add_3)

TransactionResultEntity.jvm_getTransactionResultInterface_1 <- function(this, orderNumber) {
        jcaught1 <- tryCatch({
            resultHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            updateKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(updateKeyAndValue, "jm_put_2", OrderData.jstatic_ID(), orderNumber)
            resultHashMap <- JR.sendSuper(TransactionResultEntity.jclass, this, "jm_getRow_1", updateKeyAndValue)
            if (!is.null(resultHashMap)) {
                transactionResult <- TransactionResult.jnew_1(resultHashMap)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "getTransactionResultInterface")
                }
                return(transactionResult)
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getTransactionResultInterface", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_getTransactionResultInterface_1", TransactionResultEntity.jvm_getTransactionResultInterface_1)

TransactionResultEntity.jvm_createTableStatement_0 <- function(this) {
        paymentTransactionKeysFactory <- PaymentTransactionKeysFactory.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", OrderData.jstatic_ID()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "RESULT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "PNREF"))), "jm_append_1", JR.get(this$sqlTypeStrings, "TWELVE_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "RESPMSG"))), "jm_append_1", JR.get(this$sqlTypeStrings, "BLOB_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AUTHCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "SIX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AVSADDR"))), "jm_append_1", JR.get(this$sqlTypeStrings, "ONE_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AVSZIP"))), "jm_append_1", JR.get(this$sqlTypeStrings, "ONE_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ORIGRESULT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "STATUS"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FRAUDCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "TWO_INT_NOT_NULL"))
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FRAUDMSG"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_INT_NOT_NULL"))
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ERRCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_INT_NOT_NULL"))
        JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SCORE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "THREE_INT_NOT_NULL"))
        JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON1"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON2"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON3")))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION1"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION2"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION3"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION4"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION5"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION6"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION7"))), "jm_append_1", JR.get(this$sqlTypeStrings, "FOUR_INT_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", OrderData.jstatic_ID()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_createTableStatement_0", TransactionResultEntity.jvm_createTableStatement_0)

TransactionResultEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(TransactionResultEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_createTable_0", TransactionResultEntity.jvm_createTable_0)

TransactionResultEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(TransactionResultEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(TransactionResultEntity.jclass, "jm_dropTable_0", TransactionResultEntity.jvm_dropTable_0)



