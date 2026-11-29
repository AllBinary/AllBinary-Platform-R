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
# package org.allbinary.data.tables.user.commerce.money.payment.gateway

PaymentGatewayEntity.jclass <- JR.newClass("PaymentGatewayEntity", function() AbSqlBean.jclass, function() list(PaymentGatewayEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
PaymentGatewayEntity.jclinitDone <- FALSE
PaymentGatewayEntity.jclinit <- function() {
    if (!PaymentGatewayEntity.jclinitDone) {
        PaymentGatewayEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "paymentgateways"
    invisible(NULL)
}

PaymentGatewayEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        PaymentGatewayEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
    invisible(this)
}
PaymentGatewayEntity.jnew_0 <- function() { this <- JR.newObject(PaymentGatewayEntity.jclass); PaymentGatewayEntity.jinit_0(this); this }

PaymentGatewayEntity.jvm_add_1 <- function(this, paymentGatewayInterface) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "add")
            }
            vector <- BasicArrayListD.jnew_0()
            JR.send(vector, "jm_add_1", JR.send(PaymentGatewayIdGenerator.jnew_0(), "jm_getNext_0"))
            JR.send(vector, "jm_addAllList_1", JR.send(PaymentGatewayEncryptedMapping.jnew_1(paymentGatewayInterface), "jm_toVector_0"))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(vector, "jm_add_1", time)
            JR.send(vector, "jm_add_1", time)
            JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_insert_1", vector)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, "add")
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
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_add_1", PaymentGatewayEntity.jvm_add_1)

PaymentGatewayEntity.jvm_update_1 <- function(this, paymentGatewayInterface) {
        jcaught1 <- tryCatch({
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(paymentGatewayInterface, "jm_setLastModified_1", time)
            whereKeyValuePairs <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereKeyValuePairs, "jm_put_2", JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), JR.send(paymentGatewayInterface, "jm_getStoreName_0"))
            JR.send(whereKeyValuePairs, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_NAME()), JR.send(paymentGatewayInterface, "jm_getName_0"))
            if (!is.null(JR.send(whereKeyValuePairs, "jm_get_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED")))) {
                JR.throw(Exception.jnew_1("Don't update TimeCreated for update"))
            }
            updateHashMap <- JR.send(PaymentGatewayEncryptedMapping.jnew_1(paymentGatewayInterface), "jm_toHashMap_0")
            JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_updateWhere_2", whereKeyValuePairs, updateHashMap)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "update")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "update", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_update_1", PaymentGatewayEntity.jvm_update_1)

PaymentGatewayEntity.jvm_getPaymentGatewayInterface_2 <- function(this, storeName, paymentType) {
        jcaught1 <- tryCatch({
            paymentGatewayHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            whereKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereKeyAndValue, "jm_put_2", JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), storeName)
            JR.send(whereKeyAndValue, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_NAME()), JR.send(paymentType, "jm_getName_0"))
            paymentGatewayHashMap <- JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_getRow_1", whereKeyAndValue)
            if (!is.null(paymentGatewayHashMap)) {
                userName <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(UserData.jstatic_USERNAME()))
                password <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(UserData.jstatic_PASSWORD()))
                special1 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()))
                special2 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()))
                special3 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()))
                special4 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()))
                special5 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()))
                special6 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()))
                special7 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()))
                special8 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()))
                special9 <- JR.send(paymentGatewayHashMap, "jm_get_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL9()))
                superCrypt <- SuperCrypt.jnew_1(PaymentGatewayData.jstatic_CRYPTNUM())
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_USERNAME()), JR.send(superCrypt, "jm_decrypt_1", userName))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(UserData.jstatic_PASSWORD()), JR.send(superCrypt, "jm_decrypt_1", password))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()), JR.send(superCrypt, "jm_decrypt_1", special1))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()), JR.send(superCrypt, "jm_decrypt_1", special2))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()), JR.send(superCrypt, "jm_decrypt_1", special3))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()), JR.send(superCrypt, "jm_decrypt_1", special4))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()), JR.send(superCrypt, "jm_decrypt_1", special5))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()), JR.send(superCrypt, "jm_decrypt_1", special6))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()), JR.send(superCrypt, "jm_decrypt_1", special7))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()), JR.send(superCrypt, "jm_decrypt_1", special8))
                JR.send(paymentGatewayHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_SPECIAL9()), JR.send(superCrypt, "jm_decrypt_1", special9))
                paymentGatewayInterface <- JR.send(PaymentGatewayInterfaceFactory.jnew_0(), "jm_getInstance_1", paymentGatewayHashMap)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "getPaymentGatewayInterface()")
                }
                return(paymentGatewayInterface)
            } else {
                return(JR.send(PaymentGatewayInterfaceFactory.jnew_0(), "jm_getInstance_1", paymentType))
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.concat("Command Failed for paymentType: ", JR.str(JR.send(paymentType, "jm_getName_0"))), this, "getPaymentGatewayInterface", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_getPaymentGatewayInterface_2", PaymentGatewayEntity.jvm_getPaymentGatewayInterface_2)

PaymentGatewayEntity.jvm_findPaymentTypeVectorByStore_1 <- function(this, storeName) {
        jcaught1 <- tryCatch({
            paymentGatewayNameVector <- BasicArrayListD.jnew_0()
            paymentGatewayNameVector <- JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_getColumnWhere_3", JR.toString(PaymentGatewayData.jstatic_NAME()), JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), storeName)
            if (!is.null(paymentGatewayNameVector)) {
                paymentGatewayVector <- BasicArrayListD.jnew_0()
                size <- JR.send(paymentGatewayNameVector, "jm_size_0")
                {
                    i <- 0
                    while (i < size) {
                    paymentTypeString <- JR.send(paymentGatewayNameVector, "jm_get_1", i)
                    paymentType <- JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_get_1", paymentTypeString)
                    JR.send(paymentGatewayVector, "jm_add_1", paymentType)
                        i <- JR.i32(i + 1)
                    }
                }
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "findPaymentTypeVectorByStore()")
                }
                return(paymentGatewayVector)
            } else {
                return(BasicArrayListD.jnew_0())
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "findPaymentTypeVectorByStore", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_findPaymentTypeVectorByStore_1", PaymentGatewayEntity.jvm_findPaymentTypeVectorByStore_1)

PaymentGatewayEntity.jvm_remove_2 <- function(this, storeName, paymentType) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", JR.toString(JR.get(StoreFrontData.jm_getInstance_0(), "NAME")), storeName)
            JR.send(whereHashMap, "jm_put_2", JR.toString(PaymentGatewayData.jstatic_NAME()), JR.send(paymentType, "jm_getName_0"))
            JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_deleteWhere_1", whereHashMap)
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
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_remove_2", PaymentGatewayEntity.jvm_remove_2)

PaymentGatewayEntity.jvm_createTableStatement_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE"))
        JR.send(stringBuffer, "jm_append_1", this$tableName)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "START"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_ID()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "ENABLE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_NAME()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", PaymentData.jstatic_METHOD())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_MODE()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_TESTPROTOCOL()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_TESTSERVER()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_TESTPORT()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_TESTPATH()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SERVERPROTOCOL()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SERVER()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SERVERPORT()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SERVERPATH()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", UserData.jstatic_USERNAME())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", UserData.jstatic_PASSWORD())
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_TIMEOUT()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYPROTOCOL()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYSERVER()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYPORT()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYPATH()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYUSERNAME()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYPASSWORD()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_PROXYTIMEOUT()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL1()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL2()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL3()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL4()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL5()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL6()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL7()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL8()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_SPECIAL9()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "LASTMODIFIED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(PaymentGatewayData.jstatic_ID()))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_createTableStatement_0", PaymentGatewayEntity.jvm_createTableStatement_0)

PaymentGatewayEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_createTable_0", PaymentGatewayEntity.jvm_createTable_0)

PaymentGatewayEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(PaymentGatewayEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(PaymentGatewayEntity.jclass, "jm_dropTable_0", PaymentGatewayEntity.jvm_dropTable_0)



