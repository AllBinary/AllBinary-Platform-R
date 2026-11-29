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

PaymentHelper.jclass <- JR.newClass("PaymentHelper", function() Table.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, request = NULL, value = NULL, portion = NULL), FALSE)
PaymentHelper.jclinitDone <- FALSE
PaymentHelper.jclinit <- function() {
    if (!PaymentHelper.jclinitDone) {
        PaymentHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentHelper.jinit_2 <- function(this, hashMap, pageContext) {
    Table.jinit_0(this)
    PaymentHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$portion <- Portion.jnew_1(hashMap)
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
PaymentHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentHelper.jclass); PaymentHelper.jinit_2(this, jp1, jp2); this }

PaymentHelper.jvm_getFormData_0 <- function(this) {
        this$value <- JR.send(this$request, "jm_getParameter_1", "VALUE")
}
JR.defineMethod(PaymentHelper.jclass, "jm_getFormData_0", PaymentHelper.jvm_getFormData_0)

PaymentHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Added Payment"
            paymentEntity <- JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0")
            paymentInterface <- PaymentFactory.jm_getInstance_1(this$request)
            JR.send(paymentEntity, "jm_add_2", JR.send(this$weblisketSession, "jm_getUserName_0"), paymentInterface)
            JR.send(paymentEntity, "jm_setDefault_2", JR.send(this$weblisketSession, "jm_getUserName_0"), JR.send(paymentEntity, "jm_getLastId_1", JR.send(this$weblisketSession, "jm_getUserName_0")))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "addPayment()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add Payment"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "addPayment()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentHelper.jclass, "jm_insert_0", PaymentHelper.jvm_insert_0)

PaymentHelper.jvm_select_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Selected Payment"
            paymentEntity <- JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0")
            JR.send(paymentEntity, "jm_setDefault_2", JR.send(this$weblisketSession, "jm_getUserName_0"), this$value)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "selectPayment()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to select Payment"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "selectPayment()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentHelper.jclass, "jm_select_0", PaymentHelper.jvm_select_0)

PaymentHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Removed Payment"
            paymentEntity <- JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0")
            JR.send(paymentEntity, "jm_remove_2", JR.send(this$weblisketSession, "jm_getUserName_0"), this$value)
            paymentInterface <- JR.send(paymentEntity, "jm_getDefault_1", JR.send(this$weblisketSession, "jm_getUserName_0"))
            if (is.null(paymentInterface)) {
                JR.send(paymentEntity, "jm_setDefault_2", JR.send(this$weblisketSession, "jm_getUserName_0"), JR.send(paymentEntity, "jm_getLastId_1", JR.send(this$weblisketSession, "jm_getUserName_0")))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "removePayment()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove Payment"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "removePayment()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentHelper.jclass, "jm_delete_0", PaymentHelper.jvm_delete_0)

PaymentHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentEntity <- JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0")
            success <- JR.send(paymentEntity, "jm_dropTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, JR.get(this$commonStrings, "DROP"))
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to drop Admin table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "DROP"), e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentHelper.jclass, "jm_drop_0", PaymentHelper.jvm_drop_0)

PaymentHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            paymentEntity <- JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0")
            success <- JR.send(paymentEntity, "jm_createTable_0")
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "create()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to create user table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "create()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentHelper.jclass, "jm_create_0", PaymentHelper.jvm_create_0)

PaymentHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0"), this$portion)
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
JR.defineMethod(PaymentHelper.jclass, "jm_restore_0", PaymentHelper.jvm_restore_0)

PaymentHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Backup Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0"))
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
JR.defineMethod(PaymentHelper.jclass, "jm_backup_0", PaymentHelper.jvm_backup_0)

PaymentHelper.jvm_update_0 <- function(this) {
        return(JR.get(this$commonStrings, "NOT_IMPLEMENTED"))
}
JR.defineMethod(PaymentHelper.jclass, "jm_update_0", PaymentHelper.jvm_update_0)



