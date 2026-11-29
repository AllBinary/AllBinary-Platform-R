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

ShippingAddressHelper.jclass <- JR.newClass("ShippingAddressHelper", function() BasicTable.jclass, function() list(),
    list(logUtil = NULL, stringUtil = NULL, weblisketSession = NULL, request = NULL, userName = NULL, streetAddress = NULL, portion = NULL), FALSE)
ShippingAddressHelper.jclinitDone <- FALSE
ShippingAddressHelper.jclinit <- function() {
    if (!ShippingAddressHelper.jclinitDone) {
        ShippingAddressHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingAddressHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingAddressHelper.jinit_2 <- function(this, hashMap, pageContext) {
    BasicTable.jinit_0(this)
    ShippingAddressHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        this$weblisketSession <- WeblisketSession.jnew_2(hashMap, pageContext)
        this$portion <- Portion.jnew_1(hashMap)
        JR.send(this, "jm_getAddressForm_0")
    invisible(this)
}
ShippingAddressHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ShippingAddressHelper.jclass); ShippingAddressHelper.jinit_2(this, jp1, jp2); this }

ShippingAddressHelper.jvm_getAddressForm_0 <- function(this) {
        this$userName <- JR.send(this$request, "jm_getParameter_1", UserData.jstatic_USERNAME())
        if (is.null(this$userName)) {
            this$userName <- JR.send(this$request, "jm_getParameter_1", WeblisketSessionData.jstatic_REMOVABLEUSERNAME())
        }
        this$streetAddress <- StreetAddress.jnew_1(this$request)
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_getAddressForm_0", ShippingAddressHelper.jvm_getAddressForm_0)

ShippingAddressHelper.jvm_drop_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(ShippingAddressesEntity.jnew_1(JR.get(this$stringUtil, "EMPTY_STRING")), "jm_drop_0")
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
JR.defineMethod(ShippingAddressHelper.jclass, "jm_drop_0", ShippingAddressHelper.jvm_drop_0)

ShippingAddressHelper.jvm_create_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.send(ShippingAddressesEntity.jnew_1(JR.get(this$stringUtil, "EMPTY_STRING")), "jm_createTable_0")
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
JR.defineMethod(ShippingAddressHelper.jclass, "jm_create_0", ShippingAddressHelper.jvm_create_0)

ShippingAddressHelper.jvm_restore_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Restore Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_restoreTable_2", ShippingAddressesEntity.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")), this$portion)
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
JR.defineMethod(ShippingAddressHelper.jclass, "jm_restore_0", ShippingAddressHelper.jvm_restore_0)

ShippingAddressHelper.jvm_backup_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Backup Successful"
            result <- JR.send(AbSqlTableUtil.jm_getInstance_0(), "jm_backupTable_1", ShippingAddressesEntity.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")))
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
JR.defineMethod(ShippingAddressHelper.jclass, "jm_backup_0", ShippingAddressHelper.jvm_backup_0)

ShippingAddressHelper.jvm_insert_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Added Shipping Address"
            JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_add_1", this$streetAddress)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "insert")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to add Shipping streetAddress"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "insert", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_insert_0", ShippingAddressHelper.jvm_insert_0)

ShippingAddressHelper.jvm_update_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Updated Shipping Address"
            JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_update_1", this$streetAddress)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", "Successfull update of a Users Shipping Address table", this, "update()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed update of a Users Shipping Address Table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "update", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_update_0", ShippingAddressHelper.jvm_update_0)

ShippingAddressHelper.jvm_setToBillingAddress_0 <- function(this) {
        jcaught1 <- tryCatch({
            streetAddress <- JR.send(JR.send(BillingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_getDefault_0")
            if (!is.null(streetAddress)) {
                JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_add_1", streetAddress)
            } else {
                return("No Billing Address")
            }
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed Setting Shipping address to Billing Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setToBillingAddress()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_setToBillingAddress_0", ShippingAddressHelper.jvm_setToBillingAddress_0)

ShippingAddressHelper.jvm_delete_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Removed Shipping Address"
            JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_remove_1", JR.send(this$streetAddress, "jm_getId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "remove()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to remove Shipping Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "remove()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_delete_0", ShippingAddressHelper.jvm_delete_0)

ShippingAddressHelper.jvm_set_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- "Successfully Set Shipping Address"
            JR.send(JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this$weblisketSession, "jm_getUserName_0")), "jm_setDefault_1", JR.send(this$streetAddress, "jm_getId_0"))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "set()")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set Shipping Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "set()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingAddressHelper.jclass, "jm_set_0", ShippingAddressHelper.jvm_set_0)



