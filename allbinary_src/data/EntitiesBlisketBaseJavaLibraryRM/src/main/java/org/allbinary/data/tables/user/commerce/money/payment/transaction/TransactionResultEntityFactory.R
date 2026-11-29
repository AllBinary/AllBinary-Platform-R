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

TransactionResultEntityFactory.jclass <- JR.newClass("TransactionResultEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
TransactionResultEntityFactory.jcell_instance <- NULL
TransactionResultEntityFactory.jclinitDone <- FALSE
TransactionResultEntityFactory.jclinit <- function() {
    if (!TransactionResultEntityFactory.jclinitDone) {
        TransactionResultEntityFactory.jclinitDone <<- TRUE
        TransactionResultEntityFactory.jcell_instance <<- TransactionResultEntityFactory.jnew_0()
    }
    invisible(NULL)
}
TransactionResultEntityFactory.jstatic_instance <- function() { TransactionResultEntityFactory.jclinit(); TransactionResultEntityFactory.jcell_instance }
TransactionResultEntityFactory.jsetstatic_instance <- function(jvalue) { TransactionResultEntityFactory.jclinit(); TransactionResultEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransactionResultEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

TransactionResultEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransactionResultEntityFactory.jfields(this)
    invisible(this)
}
TransactionResultEntityFactory.jnew_0 <- function() { this <- JR.newObject(TransactionResultEntityFactory.jclass); TransactionResultEntityFactory.jinit_0(this); this }

TransactionResultEntityFactory.jm_getInstance_0 <- function() {
        return(TransactionResultEntityFactory.jstatic_instance())
}

TransactionResultEntityFactory.jvm_getTransactionResultEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(TransactionResultEntity.jnew_0())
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
JR.defineMethod(TransactionResultEntityFactory.jclass, "jm_getTransactionResultEntityInstance_0", TransactionResultEntityFactory.jvm_getTransactionResultEntityInstance_0)



