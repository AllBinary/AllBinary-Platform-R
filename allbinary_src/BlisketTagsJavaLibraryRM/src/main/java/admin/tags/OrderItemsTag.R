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

OrderItemsTag.jclass <- JR.newClass("OrderItemsTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, status = NULL), FALSE)
OrderItemsTag.jclinitDone <- FALSE
OrderItemsTag.jclinit <- function() {
    if (!OrderItemsTag.jclinitDone) {
        OrderItemsTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderItemsTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

OrderItemsTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    OrderItemsTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", OrderItemsHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", OrderItemsRequestHelperFactory.jnew_0())
    invisible(this)
}
OrderItemsTag.jnew_0 <- function() { this <- JR.newObject(OrderItemsTag.jclass); OrderItemsTag.jinit_0(this); this }

OrderItemsTag.jvm_setStatus_1 <- function(this, value) {
        this$status <- value
}
JR.defineMethod(OrderItemsTag.jclass, "jm_setStatus_1", OrderItemsTag.jvm_setStatus_1)

OrderItemsTag.jvm_setOrderStatus_0 <- function(this) {
        jcaught1 <- tryCatch({
            anyType <- JR.send(OrderItemsRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
            if (is.null(this$status)) {
                helperClass <- JR.className(anyType)
                method <- JR.send(helperClass, "jm_getMethod_2", "setOrderStatus", NULL)
                result <- JR.send(method, "jm_invoke_2", anyType, NULL)
                return(result)
            } else {
                helperClass <- JR.className(anyType)
                methodParams <- JR.arrayOf(list(), JR.className(this$status))
                method <- JR.send(helperClass, "jm_getMethod_2", "setOrderStatus", methodParams)
                methodArgs <- JR.arrayOf(list(), this$status)
                result <- JR.send(method, "jm_invoke_2", anyType, methodArgs)
                return(result)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, LicensingException.jclass)) {
                e <- jcaught1
            JR.throw(e)
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- JR.concat("Failed to set Order status to: ", JR.str(this$status))
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setOrderStatus()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsTag.jclass, "jm_setOrderStatus_0", OrderItemsTag.jvm_setOrderStatus_0)

OrderItemsTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", OrderHistoryData.jstatic_STATUS(), this$status)
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", OrderHistoryData.jstatic_SETSTATUS()) == 0) {
                        JR.send(JR.send(this$pageContext, "jm_getOut_0"), "jm_print_1", JR.send(this, "jm_setOrderStatus_0"))
                    } else {
                        return(JR.sendSuper(OrderItemsTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(OrderItemsTag.jclass, "jm_doStartTag_0", OrderItemsTag.jvm_doStartTag_0)



