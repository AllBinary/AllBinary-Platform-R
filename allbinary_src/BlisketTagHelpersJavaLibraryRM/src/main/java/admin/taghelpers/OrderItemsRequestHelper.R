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

OrderItemsRequestHelper.jclass <- JR.newClass("OrderItemsRequestHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, request = NULL, id = NULL, groupId = NULL, status = NULL), FALSE)
OrderItemsRequestHelper.jclinitDone <- FALSE
OrderItemsRequestHelper.jclinit <- function() {
    if (!OrderItemsRequestHelper.jclinitDone) {
        OrderItemsRequestHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderItemsRequestHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrderItemsRequestHelper.jinit_2 <- function(this, hashMap, pageContext) {
    TagHelper.jinit_0(this)
    OrderItemsRequestHelper.jfields(this)
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
OrderItemsRequestHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OrderItemsRequestHelper.jclass); OrderItemsRequestHelper.jinit_2(this, jp1, jp2); this }

OrderItemsRequestHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_ID())
        this$groupId <- JR.send(this$request, "jm_getParameter_1", ShippingMethodData.jstatic_GROUP())
        this$status <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_STATUS())
}
JR.defineMethod(OrderItemsRequestHelper.jclass, "jm_getFormData_0", OrderItemsRequestHelper.jvm_getFormData_0)

OrderItemsRequestHelper.jvm_setOrderStatus_1 <- function(this, newStatus) {
        jcaught1 <- tryCatch({
            if (is.null(newStatus)) {
                newStatus <- this$status
            }
            success <- JR.concat("Status successfully set to: ", JR.str(newStatus))
            JR.send(OrderItemsEntityFactory.jm_getInstance_0(), "jm_setStatus_3", this$id, this$groupId, newStatus)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "setOrderStatus(newStatus)")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view order table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setOrderStatus(newStatus)", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsRequestHelper.jclass, "jm_setOrderStatus_1", OrderItemsRequestHelper.jvm_setOrderStatus_1)

OrderItemsRequestHelper.jvm_setOrderStatus_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.concat("Status successfully set to: ", JR.str(this$status))
            JR.send(OrderItemsEntityFactory.jm_getInstance_0(), "jm_setStatus_3", this$id, this$groupId, this$status)
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "setOrderStatus(newStatus)")
            }
            return(success)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view order table"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setOrderStatus(newStatus)", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderItemsRequestHelper.jclass, "jm_setOrderStatus_0", OrderItemsRequestHelper.jvm_setOrderStatus_0)



