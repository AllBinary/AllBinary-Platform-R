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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

TransactionResult.jclass <- JR.newClass("TransactionResult", function() JObject.jclass, function() list(TransactionResultInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, keyValuePairs = NULL, result = NULL), FALSE)
TransactionResult.jclinitDone <- FALSE
TransactionResult.jclinit <- function() {
    if (!TransactionResult.jclinitDone) {
        TransactionResult.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TransactionResult.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TransactionResult.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TransactionResult.jnew_1 <- function(jp1) { this <- JR.newObject(TransactionResult.jclass); TransactionResult.jinit_1(this, jp1); this }

TransactionResult.jvm_toString_0 <- function(this) {
        return(this$result)
}
JR.defineMethod(TransactionResult.jclass, "jm_toString_0", TransactionResult.jvm_toString_0)

TransactionResult.jvm_toHashMap_0 <- function(this) {
        return(this$keyValuePairs)
}
JR.defineMethod(TransactionResult.jclass, "jm_toHashMap_0", TransactionResult.jvm_toHashMap_0)

TransactionResult.jvm_getAllPossibleKeys_0 <- function(this) {
        paymentTransactionKeysFactory <- PaymentTransactionKeysFactory.jm_getInstance_0()
        verisignResponseKeys <- BasicArrayListD.jnew_0()
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "RESULT")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "PNREF")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "RESPMSG")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AUTHCODE")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AVSADDR")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "AVSZIP")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ORIGRESULT")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "STATUS")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FRAUDCODE")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "FRAUDMSG")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "ERRCODE")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "SCORE")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON1")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON2")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "REASON3")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION1")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION2")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION3")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION4")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION5")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION6")))
        JR.send(verisignResponseKeys, "jm_add_1", JR.toString(JR.get(paymentTransactionKeysFactory, "EXCEPTION7")))
        return(verisignResponseKeys)
}
JR.defineMethod(TransactionResult.jclass, "jm_getAllPossibleKeys_0", TransactionResult.jvm_getAllPossibleKeys_0)

TransactionResult.jvm_getValues_0 <- function(this) {
        keyVector <- JR.send(this, "jm_getAllPossibleKeys_0")
        valueVector <- BasicArrayListD.jnew_0()
        size <- JR.send(keyVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            key <- JR.send(keyVector, "jm_get_1", i)
            if (JR.send(this$keyValuePairs, "jm_containsKey_1", key)) {
                JR.send(valueVector, "jm_add_1", JR.send(this$keyValuePairs, "jm_get_1", key))
            } else {
                stringUtil <- StringUtil.jm_getInstance_0()
                JR.send(valueVector, "jm_add_1", JR.get(stringUtil, "EMPTY_STRING"))
            }
                i <- JR.i32(i + 1)
            }
        }
        return(valueVector)
}
JR.defineMethod(TransactionResult.jclass, "jm_getValues_0", TransactionResult.jvm_getValues_0)

TransactionResult.jvm_getPnRef_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "PNREF"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getPnRef_0", TransactionResult.jvm_getPnRef_0)

TransactionResult.jvm_getRespMsg_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "RESPMSG"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getRespMsg_0", TransactionResult.jvm_getRespMsg_0)

TransactionResult.jvm_getResult_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "RESULT"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getResult_0", TransactionResult.jvm_getResult_0)

TransactionResult.jvm_getScore_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "SCORE"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getScore_0", TransactionResult.jvm_getScore_0)

TransactionResult.jvm_getStatus_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "STATUS"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getStatus_0", TransactionResult.jvm_getStatus_0)

TransactionResult.jvm_getFraudCode_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "FRAUDCODE"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getFraudCode_0", TransactionResult.jvm_getFraudCode_0)

TransactionResult.jvm_getFraudMsg_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "FRAUDMSG"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getFraudMsg_0", TransactionResult.jvm_getFraudMsg_0)

TransactionResult.jvm_getOrigResult_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "ORIGRESULT"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getOrigResult_0", TransactionResult.jvm_getOrigResult_0)

TransactionResult.jvm_getAvsAddr_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "AVSADDR"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getAvsAddr_0", TransactionResult.jvm_getAvsAddr_0)

TransactionResult.jvm_getAvsZip_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "AVSZIP"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getAvsZip_0", TransactionResult.jvm_getAvsZip_0)

TransactionResult.jvm_getErrCode_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "ERRCODE"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getErrCode_0", TransactionResult.jvm_getErrCode_0)

TransactionResult.jvm_getException1_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION1"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException1_0", TransactionResult.jvm_getException1_0)

TransactionResult.jvm_getException2_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION2"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException2_0", TransactionResult.jvm_getException2_0)

TransactionResult.jvm_getException3_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION3"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException3_0", TransactionResult.jvm_getException3_0)

TransactionResult.jvm_getException4_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION4"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException4_0", TransactionResult.jvm_getException4_0)

TransactionResult.jvm_getException5_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION5"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException5_0", TransactionResult.jvm_getException5_0)

TransactionResult.jvm_getException6_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION6"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException6_0", TransactionResult.jvm_getException6_0)

TransactionResult.jvm_getException7_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "EXCEPTION7"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getException7_0", TransactionResult.jvm_getException7_0)

TransactionResult.jvm_getReason1_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "REASON1"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getReason1_0", TransactionResult.jvm_getReason1_0)

TransactionResult.jvm_getReason2_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "REASON2"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getReason2_0", TransactionResult.jvm_getReason2_0)

TransactionResult.jvm_getReason3_0 <- function(this) {
        return(JR.send(this$keyValuePairs, "jm_get_1", JR.toString(JR.get(PaymentTransactionKeysFactory.jm_getInstance_0(), "REASON3"))))
}
JR.defineMethod(TransactionResult.jclass, "jm_getReason3_0", TransactionResult.jvm_getReason3_0)



