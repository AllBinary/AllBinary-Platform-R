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

PaymentTag.jclass <- JR.newClass("PaymentTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, storeName = NULL, propertiesHashMap = NULL), FALSE)
PaymentTag.jclinitDone <- FALSE
PaymentTag.jclinit <- function() {
    if (!PaymentTag.jclinitDone) {
        PaymentTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    PaymentTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", PaymentHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", PaymentHelperFactory.jnew_0())
    invisible(this)
}
PaymentTag.jnew_0 <- function() { this <- JR.newObject(PaymentTag.jclass); PaymentTag.jinit_0(this); this }

PaymentTag.jvm_setStoreName_1 <- function(this, value) {
        this$storeName <- value
}
JR.defineMethod(PaymentTag.jclass, "jm_setStoreName_1", PaymentTag.jvm_setStoreName_1)

PaymentTag.jvm_select_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(PaymentHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            addressHelperClass <- JR.className(anyType)
            method <- JR.send(addressHelperClass, "jm_getMethod_2", "select", NULL)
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
            error <- "Failed to select Payment"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "selectPayment()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentTag.jclass, "jm_select_0", PaymentTag.jvm_select_0)

PaymentTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                this$propertiesHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
                JR.send(this$propertiesHashMap, "jm_put_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), this$storeName)
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", PaymentData.jstatic_SELECT()) == 0) {
                        output <- JR.send(this, "jm_select_0")
                        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "JSPTAGEXTRAOUTPUT"))) {
                            JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.concat(JR.str(output), "<br />"))
                        }
                        return(this$EVAL_BODY_INCLUDE)
                    } else {
                        return(JR.sendSuper(PaymentTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(PaymentTag.jclass, "jm_doStartTag_0", PaymentTag.jvm_doStartTag_0)



