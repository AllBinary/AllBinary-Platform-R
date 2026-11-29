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

TransactionEntity.jclass <- JR.newClass("TransactionEntity", function() AbSqlBean.jclass, function() list(TransactionEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
TransactionEntity.jclinitDone <- FALSE
TransactionEntity.jclinit <- function() {
    if (!TransactionEntity.jclinitDone) {
        TransactionEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransactionEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "vtrans"
    invisible(NULL)
}

TransactionEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        TransactionEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
TransactionEntity.jnew_0 <- function() { this <- JR.newObject(TransactionEntity.jclass); TransactionEntity.jinit_0(this); this }

TransactionEntity.jvm_remove_2 <- function(this, userName, orderNumber) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", OrderData.jstatic_ID(), orderNumber)
            JR.send(whereHashMap, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            JR.sendSuper(TransactionEntity.jclass, this, "jm_deleteWhere_1", whereHashMap)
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
JR.defineMethod(TransactionEntity.jclass, "jm_remove_2", TransactionEntity.jvm_remove_2)

TransactionEntity.jvm_add_3 <- function(this, userName, orderNumber, paymentTransactionInterface) {
        jcaught1 <- tryCatch({
            values <- BasicArrayListD.jnew_0()
            JR.send(values, "jm_add_1", orderNumber)
            JR.send(values, "jm_add_1", userName)
            JR.send(values, "jm_addAllList_1", JR.send(paymentTransactionInterface, "jm_toVector_0"))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(values, "jm_add_1", time)
            JR.send(values, "jm_add_1", time)
            JR.sendSuper(TransactionEntity.jclass, this, "jm_insert_1", values)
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
JR.defineMethod(TransactionEntity.jclass, "jm_add_3", TransactionEntity.jvm_add_3)

TransactionEntity.jvm_createTableStatement_0 <- function(this) {
        paymentTransactionKeysFactory <- PaymentTransactionKeysFactory.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", OrderData.jstatic_ID()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "TRXTYPE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "TENDER"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ACCT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXPDATE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AMT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AUTHCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "MICR"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "CHECKNUM"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "NAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "STREET"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "CITY"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "STATE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ZIP"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DL"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EMAIL"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COMMENT1"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COMMENT2"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ORIGID"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "PONUM"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DESC"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DESC1TO4"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "INVNUM"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOZIP"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SWIPE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "TAXAMT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COMMCARD"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DUTYAMT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FREIGHTAMT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ORDERDATE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "TAXEXEMPT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COUNTRYCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "CUSTCODE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "CVV2"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ABA"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ACCTTYPE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DISCOUNT"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FIRSTNAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "LASTNAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPFROMZIP"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "PRENOTE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "CHKTYPE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "DOB"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "PHONENUM"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SS"))), "jm_append_1", " VARCHAR(30) NOT NULL,"), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COMPANYNAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "COUNTRY"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOCITY"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOFIRSTNAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOLASTNAME"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOSTATE"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SHIPTOSTREET"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SPECIAL1"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SPECIAL2"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SPECIAL3"))), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", OrderData.jstatic_ID()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(TransactionEntity.jclass, "jm_createTableStatement_0", TransactionEntity.jvm_createTableStatement_0)

TransactionEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(TransactionEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(TransactionEntity.jclass, "jm_createTable_0", TransactionEntity.jvm_createTable_0)

TransactionEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(TransactionEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(TransactionEntity.jclass, "jm_dropTable_0", TransactionEntity.jvm_dropTable_0)



