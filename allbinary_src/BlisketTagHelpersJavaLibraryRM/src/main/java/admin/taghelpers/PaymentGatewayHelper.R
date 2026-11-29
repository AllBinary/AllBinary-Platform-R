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
# package admin.taghelpers

PaymentGatewayHelper.jclass <- JR.newClass("PaymentGatewayHelper", function() BasicTable.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, httpServletRequest = NULL, portion = NULL), FALSE)
PaymentGatewayHelper.jclinitDone <- FALSE
PaymentGatewayHelper.jclinit <- function() {
    if (!PaymentGatewayHelper.jclinitDone) {
        PaymentGatewayHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayHelper.jinit_2 <- function(this, hashMap, pageContext) {
    BasicTable.jinit_0(this)
    PaymentGatewayHelper.jfields(this)
        jcaught1 <- tryCatch({
            this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
            this$httpServletRequest <- JR.send(pageContext, "jm_getRequest_0")
            this$portion <- Portion.jnew_1(hashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENTERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
PaymentGatewayHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentGatewayHelper.jclass); PaymentGatewayHelper.jinit_2(this, jp1, jp2); this }

PaymentGatewayHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayInterface <- JR.send(PaymentGatewayInterfaceFactory.jnew_0(), "jm_getInstance_1", this$httpServletRequest)
            JR.send(paymentGatewayInterface, "jm_setStoreName_1", JR.send(this$weblisketSession, "jm_getStoreName_0"))
            JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_add_1", paymentGatewayInterface)
            success <- "Successfully Added New Payment Gateway"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert()")
            }
            return(JR.concat(JR.str(success), "<br/>"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "add()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br>")), "Exception: ")), JR.str(e))), "<br>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_insert_0", PaymentGatewayHelper.jvm_insert_0)

PaymentGatewayHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayInterface <- JR.send(PaymentGatewayInterfaceFactory.jnew_0(), "jm_getInstance_1", this$httpServletRequest)
            JR.send(paymentGatewayInterface, "jm_setStoreName_1", JR.send(this$weblisketSession, "jm_getStoreName_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                stringBuffer <- StringMaker.jnew_0()
                JR.send(stringBuffer, "jm_append_1", "Gateway Name: ")
                JR.send(stringBuffer, "jm_append_1", JR.send(paymentGatewayInterface, "jm_getName_0"))
                JR.send(stringBuffer, "jm_append_1", " HashMap=")
                JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(paymentGatewayInterface, "jm_toHashMap_1", TRUE)))
                JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "update()")
            }
            JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_update_1", paymentGatewayInterface)
            success <- "Successfully Updated Payment Gateway information"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "update()")
            }
            return(JR.concat(JR.str(success), "<br/>"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to update payment gateway information"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br/>")), "Exception: ")), JR.str(e))), "<br/>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_update_0", PaymentGatewayHelper.jvm_update_0)

PaymentGatewayHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentGatewayInterface <- JR.send(PaymentGatewayInterfaceFactory.jnew_0(), "jm_getInstance_1", this$httpServletRequest)
            JR.send(paymentGatewayInterface, "jm_setStoreName_1", JR.send(this$weblisketSession, "jm_getStoreName_0"))
            storeName <- JR.send(paymentGatewayInterface, "jm_getStoreName_0")
            gatewayName <- JR.send(paymentGatewayInterface, "jm_getName_0")
            JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_remove_2", storeName, JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_get_1", gatewayName))
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", "Successfully Removed payment gateway where store name=")
            JR.send(stringBuffer, "jm_append_1", storeName)
            JR.send(stringBuffer, "jm_append_1", " and gateway name=")
            JR.send(stringBuffer, "jm_append_1", gatewayName)
            success <- JR.toString(stringBuffer)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(JR.concat(JR.str(success), "<br/>"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove payment gateway from table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "remove()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br/>")), "Exception: ")), JR.str(e))), "<br>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_delete_0", PaymentGatewayHelper.jvm_delete_0)

PaymentGatewayHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_dropTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$commonStrings, "DROP"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop payment transaction result table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_drop_0", PaymentGatewayHelper.jvm_drop_0)

PaymentGatewayHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(PaymentGatewayEntityFactory.jm_getInstance_0(), "jm_createTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "create()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create payment transaction result table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_create_0", PaymentGatewayHelper.jvm_create_0)

PaymentGatewayHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", PaymentGatewayEntityFactory.jm_getInstance_0(), this$portion)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "restore()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to restore backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "restore()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_restore_0", PaymentGatewayHelper.jvm_restore_0)

PaymentGatewayHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", PaymentGatewayEntityFactory.jm_getInstance_0())
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "backup()")
            }
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to make backup"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "backup()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayHelper.jclass, "jm_backup_0", PaymentGatewayHelper.jvm_backup_0)



