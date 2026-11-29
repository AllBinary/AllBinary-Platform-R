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
# package org.allbinary.data.tables.user.commerce.money.payment

PaymentEntity.jclass <- JR.newClass("PaymentEntity", function() AbSqlBean.jclass, function() list(PaymentEntityInterface.jclass),
    list(logUtil = NULL, tableName = NULL), FALSE)
PaymentEntity.jclinitDone <- FALSE
PaymentEntity.jclinit <- function() {
    if (!PaymentEntity.jclinitDone) {
        PaymentEntity.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentEntity.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$tableName <- "payment"
    invisible(NULL)
}

PaymentEntity.jinit_0 <- function(this) {
        AbSqlBean.jinit_1(this, UserDbInitInfo.jnew_0())
        PaymentEntity.jfields(this)
        JR.send(this, "jm_setTableName_1", this$tableName)
    invisible(this)
}
PaymentEntity.jnew_0 <- function() { this <- JR.newObject(PaymentEntity.jclass); PaymentEntity.jinit_0(this); this }

PaymentEntity.jvm_getLastId_1 <- function(this, userName) {
        return(JR.sendSuper(PaymentEntity.jclass, this, "jm_getLargestIntegerInColumnWhere_3", PaymentData.jstatic_ID(), UserData.jstatic_USERNAME(), userName))
}
JR.defineMethod(PaymentEntity.jclass, "jm_getLastId_1", PaymentEntity.jvm_getLastId_1)

PaymentEntity.jvm_setDefault_2 <- function(this, userName, index) {
        jcaught1 <- tryCatch({
            updateKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            whereKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereKeyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            paymentInterface <- JR.send(this, "jm_getDefault_1", userName)
            if (!is.null(paymentInterface)) {
                JR.send(updateKeyAndValue, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
                JR.send(whereKeyAndValue, "jm_put_2", PaymentData.jstatic_ID(), JR.send(paymentInterface, "jm_getId_0"))
                JR.sendSuper(PaymentEntity.jclass, this, "jm_updateWhere_2", whereKeyAndValue, updateKeyAndValue)
            }
            JR.send(updateKeyAndValue, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.get(EntryData.jm_getInstance_0(), "DEFAULT"))
            JR.send(whereKeyAndValue, "jm_put_2", PaymentData.jstatic_ID(), JR.toString(index))
            JR.sendSuper(PaymentEntity.jclass, this, "jm_updateWhere_2", whereKeyAndValue, updateKeyAndValue)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "setDefault")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "setDefault", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentEntity.jclass, "jm_setDefault_2", PaymentEntity.jvm_setDefault_2)

PaymentEntity.jvm_get_1 <- function(this, userName) {
        jcaught1 <- tryCatch({
            paymentVector <- BasicArrayListD.jnew_0()
            keyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(keyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            paymentList <- JR.sendSuper(PaymentEntity.jclass, this, "jm_getRows_1", keyAndValue)
            size <- JR.send(paymentList, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                paymentHashMap <- JR.send(paymentList, "jm_get_1", index)
                payment <- Payment.jnew_1(paymentHashMap)
                if (!is.null(payment)) {
                    JR.send(paymentVector, "jm_add_1", payment)
                }
                    index <- JR.i32(index + 1)
                }
            }
            return(paymentVector)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, JR.get(this$commonStrings, "GET"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentEntity.jclass, "jm_get_1", PaymentEntity.jvm_get_1)

PaymentEntity.jvm_getDefault_1 <- function(this, userName) {
        jcaught1 <- tryCatch({
            paymentHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            updateKeyAndValue <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(updateKeyAndValue, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.get(EntryData.jm_getInstance_0(), "DEFAULT"))
            JR.send(updateKeyAndValue, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            paymentHashMap <- JR.sendSuper(PaymentEntity.jclass, this, "jm_getRow_1", updateKeyAndValue)
            if (!is.null(paymentHashMap)) {
                payment <- Payment.jnew_1(paymentHashMap)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "SUCCESS"), this, "getDefault")
                }
                return(payment)
            } else {
                return(NULL)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "getDefault", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentEntity.jclass, "jm_getDefault_1", PaymentEntity.jvm_getDefault_1)

PaymentEntity.jvm_remove_2 <- function(this, userName, index) {
        jcaught1 <- tryCatch({
            whereHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(whereHashMap, "jm_put_2", UserData.jstatic_USERNAME(), userName)
            JR.send(whereHashMap, "jm_put_2", PaymentData.jstatic_ID(), JR.toString(index))
            JR.sendSuper(PaymentEntity.jclass, this, "jm_deleteWhere_1", whereHashMap)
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
JR.defineMethod(PaymentEntity.jclass, "jm_remove_2", PaymentEntity.jvm_remove_2)

PaymentEntity.jvm_add_2 <- function(this, userName, paymentInterface) {
        jcaught1 <- tryCatch({
            vector <- BasicArrayListD.jnew_0()
            JR.send(vector, "jm_add_1", JR.send(PaymentIdGenerator.jnew_0(), "jm_getNext_0"))
            JR.send(vector, "jm_add_1", userName)
            JR.send(vector, "jm_add_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getName_0"))
            JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getType_0"))
            JR.send(vector, "jm_add_1", JR.send(paymentInterface, "jm_getExpiration_0"))
            random <- JR.send(Random.jnew_0(), "jm_nextInt_1", SuperCrypt.jstatic_KEYMAX())
            JR.send(vector, "jm_add_1", JR.send(SuperCrypt.jnew_1(random), "jm_encrypt_1", JR.send(paymentInterface, "jm_getNumber_0")))
            JR.send(vector, "jm_add_1", JR.toString(random))
            calendar <- Calendar.jm_getInstance_0()
            time <- JR.newString(JR.toString(JR.send(calendar, "jm_getTimeInMillis_0")))
            JR.send(vector, "jm_add_1", time)
            JR.sendSuper(PaymentEntity.jclass, this, "jm_insert_1", vector)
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
JR.defineMethod(PaymentEntity.jclass, "jm_add_2", PaymentEntity.jvm_add_2)

PaymentEntity.jvm_createTableStatement_0 <- function(this) {
        entryData <- EntryData.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(stringBuffer, "jm_append_1", JR.get(this$sqlStrings, "CREATE_TABLE")), "jm_append_1", this$tableName), "jm_append_1", JR.get(this$sqlStrings, "START")), "jm_append_1", PaymentData.jstatic_ID()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_AUTO_INCREMENT_NOT_NULL")), "jm_append_1", UserData.jstatic_USERNAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(entryData, "DEFAULT")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", PaymentData.jstatic_NAME()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", PaymentData.jstatic_TYPE()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", PaymentData.jstatic_EXPIRATION()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", PaymentData.jstatic_NUMBER()), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_CHAR_COLUMN_NOT_NULL")), "jm_append_1", JR.get(entryData, "ENCRYPTION")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(entryData, "TIMECREATED")), "jm_append_1", JR.get(this$sqlTypeStrings, "MAX_BIG_INT_UNSIGNED_NOT_NULL")), "jm_append_1", JR.get(this$sqlStrings, "PRIMARY_KEY")), "jm_append_1", PaymentData.jstatic_ID()), "jm_append_1", JR.get(this$sqlStrings, "END"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PaymentEntity.jclass, "jm_createTableStatement_0", PaymentEntity.jvm_createTableStatement_0)

PaymentEntity.jvm_createTable_0 <- function(this) {
        return(JR.sendSuper(PaymentEntity.jclass, this, "jm_createTable_1", JR.send(this, "jm_createTableStatement_0")))
}
JR.defineMethod(PaymentEntity.jclass, "jm_createTable_0", PaymentEntity.jvm_createTable_0)

PaymentEntity.jvm_drop_0 <- function(this) {
        return(JR.sendSuper(PaymentEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(PaymentEntity.jclass, "jm_drop_0", PaymentEntity.jvm_drop_0)

PaymentEntity.jvm_insert_1 <- function(this, values) {
        JR.sendSuper(PaymentEntity.jclass, this, "jm_insert_1", values)
}
JR.defineMethod(PaymentEntity.jclass, "jm_insert_1", PaymentEntity.jvm_insert_1)

PaymentEntity.jvm_dropTable_0 <- function(this) {
        return(JR.sendSuper(PaymentEntity.jclass, this, "jm_dropTable_0"))
}
JR.defineMethod(PaymentEntity.jclass, "jm_dropTable_0", PaymentEntity.jvm_dropTable_0)



