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

TransactionEntityFactory.jclass <- JR.newClass("TransactionEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransactionEntityFactory.jcell_instance <- NULL
TransactionEntityFactory.jclinitDone <- FALSE
TransactionEntityFactory.jclinit <- function() {
    if (!TransactionEntityFactory.jclinitDone) {
        TransactionEntityFactory.jclinitDone <<- TRUE
        TransactionEntityFactory.jcell_instance <<- TransactionEntityFactory.jnew_0()
    }
    invisible(NULL)
}
TransactionEntityFactory.jstatic_instance <- function() { TransactionEntityFactory.jclinit(); TransactionEntityFactory.jcell_instance }
TransactionEntityFactory.jsetstatic_instance <- function(jvalue) { TransactionEntityFactory.jclinit(); TransactionEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransactionEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransactionEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransactionEntityFactory.jfields(this)
    invisible(this)
}
TransactionEntityFactory.jnew_0 <- function() { this <- JR.newObject(TransactionEntityFactory.jclass); TransactionEntityFactory.jinit_0(this); this }

TransactionEntityFactory.jm_getInstance_0 <- function() {
        return(TransactionEntityFactory.jstatic_instance())
}

TransactionEntityFactory.jvm_getTransactionEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(TransactionEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(TransactionEntityFactory.jclass, "jm_getTransactionEntityInstance_0", TransactionEntityFactory.jvm_getTransactionEntityInstance_0)



