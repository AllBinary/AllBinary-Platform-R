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

OrderHistoryTag.jclass <- JR.newClass("OrderHistoryTag", function() TableTag.jclass, function() list(),
    list(logUtil = NULL, status = NULL), FALSE)
OrderHistoryTag.jclinitDone <- FALSE
OrderHistoryTag.jclinit <- function() {
    if (!OrderHistoryTag.jclinitDone) {
        OrderHistoryTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryTag.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

OrderHistoryTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    OrderHistoryTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", OrderHistoryHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", OrderHistoryRequestHelperFactory.jnew_0())
    invisible(this)
}
OrderHistoryTag.jnew_0 <- function() { this <- JR.newObject(OrderHistoryTag.jclass); OrderHistoryTag.jinit_0(this); this }

OrderHistoryTag.jvm_setStatus_1 <- function(this, value) {
        this$status <- value
}
JR.defineMethod(OrderHistoryTag.jclass, "jm_setStatus_1", OrderHistoryTag.jvm_setStatus_1)

OrderHistoryTag.jvm_setOrderStatus_0 <- function(this) {
        jcaught1 <- tryCatch({
            request <- JR.send(this$pageContext, "jm_getRequest_0")
            anyType <- JR.send(OrderHistoryRequestHelperFactory.jnew_0(), "jm_getInstance_2", JR.send(this, "jm_getPropertiesHashMap_0"), this$pageContext)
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
            error <- "Failed to set Order Status"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setOrderStatus()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryTag.jclass, "jm_setOrderStatus_0", OrderHistoryTag.jvm_setOrderStatus_0)

OrderHistoryTag.jvm_doStartTag_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(this, "jm_isEnabled_0")) {
                if (!is.null(JR.send(this, "jm_getCommand_0"))) {
                    JR.send(JR.send(this, "jm_getPropertiesHashMap_0"), "jm_put_2", OrderHistoryData.jstatic_STATUS(), this$status)
                    if (JR.send(JR.send(this, "jm_getCommand_0"), "jm_compareTo_1", OrderHistoryData.jstatic_SETSTATUS()) == 0) {
                        JR.send(this, "jm_setOrderStatus_0")
                    } else {
                        return(JR.sendSuper(OrderHistoryTag.jclass, this, "jm_doStartTag_0"))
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
JR.defineMethod(OrderHistoryTag.jclass, "jm_doStartTag_0", OrderHistoryTag.jvm_doStartTag_0)



