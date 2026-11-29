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
# package admin.tags

BillingAddressTag.jclass <- JR.newClass("BillingAddressTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, value = NULL), FALSE)
BillingAddressTag.jclinitDone <- FALSE
BillingAddressTag.jclinit <- function() {
    if (!BillingAddressTag.jclinitDone) {
        BillingAddressTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BillingAddressTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BillingAddressTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    BillingAddressTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", BillingAddressHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", BillingAddressHelperFactory.jnew_0())
    invisible(this)
}
BillingAddressTag.jnew_0 <- function() { this <- JR.newObject(BillingAddressTag.jclass); BillingAddressTag.jinit_0(this); this }

BillingAddressTag.jvm_setValue_1 <- function(this, value) {
        this$value <- value
}
JR.defineMethod(BillingAddressTag.jclass, "jm_setValue_1", BillingAddressTag.jvm_setValue_1)

BillingAddressTag.jvm_set_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BillingAddressHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "set", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set billing Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "set()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressTag.jclass, "jm_set_0", BillingAddressTag.jvm_set_0)

BillingAddressTag.jvm_setToShippingAddress_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(BillingAddressHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "setToShippingAddress", NULL)
            result <- JR.send(method, "jm_invoke_2", anyType, NULL)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to Set Billing address to Shipping Address"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setToShippingAddress()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressTag.jclass, "jm_setToShippingAddress_0", BillingAddressTag.jvm_setToShippingAddress_0)

BillingAddressTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", BillingAddressData.jstatic_SELECT()) == 0) {
                        JR.send(this, "jm_set_0")
                        return(this$EVAL_BODY_INCLUDE)
                    } else if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", BillingAddressData.jstatic_SETTOSHIPPINGADDRESS()) == 0) {
                        JR.send(this, "jm_setToShippingAddress_0")
                    } else {
                        return(JR.sendSuper(BillingAddressTag.jclass, this, "jm_doStartTag_0"))
                    }
                }
            }
            return(TableTag.jstatic_SKIP_BODY())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagLicensingRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            AbResponseHandler.jm_sendJspTagRedirect_2(this$pageContext, e)
            return(TableTag.jstatic_SKIP_BODY())
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BillingAddressTag.jclass, "jm_doStartTag_0", BillingAddressTag.jvm_doStartTag_0)



