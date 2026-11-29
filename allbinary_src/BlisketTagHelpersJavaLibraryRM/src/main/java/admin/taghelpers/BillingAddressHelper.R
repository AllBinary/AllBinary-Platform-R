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

BillingAddressHelper.jclass <- JR.newClass("BillingAddressHelper", function() Table.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL, weblisketSession = NULL, request = NULL, userName = NULL, streetAddress = NULL, portion = NULL), FALSE)
BillingAddressHelper.jclinitDone <- FALSE
BillingAddressHelper.jclinit <- function() {
    if (!BillingAddressHelper.jclinitDone) {
        BillingAddressHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BillingAddressHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BillingAddressHelper.jinit_2 <- function(this, hashMap, pageContext) {
    Table.jinit_0(this)
    BillingAddressHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$portion <- Portion.jnew_1(hashMap)
        JR.send(this, "jm_getAddressForm_0")
    invisible(this)
}
BillingAddressHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BillingAddressHelper.jclass); BillingAddressHelper.jinit_2(this, jp1, jp2); this }

BillingAddressHelper.jvm_getAddressForm_0 <- function(this) {
        this$userName <- JR.send(this$request, "jm_getParameter_1", UserData.jstatic_USERNAME())
        if (is.null(this$userName)) {
            this$userName <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
        }
        this$streetAddress <- StreetAddress.jnew_1(this$request)
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_getAddressForm_0", BillingAddressHelper.jvm_getAddressForm_0)

BillingAddressHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(BillingAddressesEntity.jnew_1(JR.get(this$stringUtil, "EMPTY_STRING")), "jm_drop_0")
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
JR.defineMethod(BillingAddressHelper.jclass, "jm_drop_0", BillingAddressHelper.jvm_drop_0)

BillingAddressHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(BillingAddressesEntity.jnew_1(JR.get(this$stringUtil, "EMPTY_STRING")), "jm_createTable_0")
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
JR.defineMethod(BillingAddressHelper.jclass, "jm_create_0", BillingAddressHelper.jvm_create_0)

BillingAddressHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            billingAddressesEntity <- BillingAddressesEntity.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", billingAddressesEntity, this$portion)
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
JR.defineMethod(BillingAddressHelper.jclass, "jm_restore_0", BillingAddressHelper.jvm_restore_0)

BillingAddressHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Backup Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", BillingAddressesEntity.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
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
JR.defineMethod(BillingAddressHelper.jclass, "jm_backup_0", BillingAddressHelper.jvm_backup_0)

BillingAddressHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Added Billing Address"
            JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_add_1", this$streetAddress)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "add()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add Billing Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "add()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_insert_0", BillingAddressHelper.jvm_insert_0)

BillingAddressHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Updated Billing Address"
            JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_update_1", this$streetAddress)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfull update of a user Billing Address table", this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed update of a User Billing Address Table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_update_0", BillingAddressHelper.jvm_update_0)

BillingAddressHelper.jvm_setToShippingAddress_0 <- function(this) {
        jcaught1 <- tryCatch({
            shippingAddressesEntityFactory <- ShippingAddressesEntityFactory.jm_getInstance_0()
            streetAddress <- JR.send(JR.send(shippingAddressesEntityFactory, "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_getDefault_0")
            if (!is.null(streetAddress)) {
                JR.send(JR.send(shippingAddressesEntityFactory, "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_add_1", streetAddress)
            } else {
                return("No Shipping Address")
            }
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to Set Billing address to Shipping Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setToShippingAddress()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_setToShippingAddress_0", BillingAddressHelper.jvm_setToShippingAddress_0)

BillingAddressHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Removed Billing Address"
            JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_remove_1", JR.send(this$streetAddress, "jm_getId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "delete()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove Billing Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "delete()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_delete_0", BillingAddressHelper.jvm_delete_0)

BillingAddressHelper.jvm_set_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Set Billing Address"
            JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_setDefault_1", JR.send(this$streetAddress, "jm_getId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "set()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set billing Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "set()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressHelper.jclass, "jm_set_0", BillingAddressHelper.jvm_set_0)



