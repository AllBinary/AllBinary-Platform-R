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
# package taghelpers

OrderHistoryHelper.jclass <- JR.newClass("OrderHistoryHelper", function() TagHelper.jclass, function() list(),
    list(logUtil = NULL, weblisketSession = NULL, storeFrontInterface = NULL, propertiesHashMap = NULL, pageContext = NULL, request = NULL, streetAddress = NULL, id = NULL, groupId = NULL, status = NULL, newStatus = NULL), FALSE)
OrderHistoryHelper.jclinitDone <- FALSE
OrderHistoryHelper.jclinit <- function() {
    if (!OrderHistoryHelper.jclinitDone) {
        OrderHistoryHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderHistoryHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrderHistoryHelper.jinit_2 <- function(this, propertiesHashMap, pageContext) {
    TagHelper.jinit_0(this)
    OrderHistoryHelper.jfields(this)
        this$propertiesHashMap <- propertiesHashMap
        this$pageContext <- pageContext
        this$request <- JR.send(pageContext, "jm_getRequest_0")
        storeName <- JR.send(propertiesHashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        this$newStatus <- JR.send(propertiesHashMap, "jm_get_1", OrderHistoryData.jstatic_STATUS())
        if (!is.null(storeName)) {
            this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        }
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
OrderHistoryHelper.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OrderHistoryHelper.jclass); OrderHistoryHelper.jinit_2(this, jp1, jp2); this }

OrderHistoryHelper.jvm_getFormData_0 <- function(this) {
        this$id <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_ID())
        this$groupId <- JR.send(this$request, "jm_getParameter_1", ShippingMethodData.jstatic_GROUP())
        if (is.null(this$newStatus)) {
            this$newStatus <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_STATUS())
        }
}
JR.defineMethod(OrderHistoryHelper.jclass, "jm_getFormData_0", OrderHistoryHelper.jvm_getFormData_0)

OrderHistoryHelper.jvm_setOrderStatus_0 <- function(this) {
        jcaught1 <- tryCatch({
            success <- JR.concat("Status successfully set to: ", JR.str(this$status))
            orderReviewInterface <- OrderHistoryFactory.jm_getInstance_1(this$id)
            status <- JR.send(orderReviewInterface, "jm_getStatus_0")
            if (JR.compareTo(status, OrderHistoryData.jstatic_CANCELLED()) == 0) {
                return(JR.concat(JR.str(JR.concat("Order ", JR.str(this$id))), " Already Cancelled<br/>"))
            } else if (JR.compareTo(status, OrderHistoryData.jstatic_SHIPPED()) == 0) {
                return(JR.concat(JR.str(JR.concat("Order ", JR.str(this$id))), " Already Shipped. You can't cancel a shipped order.<br/>"))
            } else if (JR.compareTo(status, OrderHistoryData.jstatic_PREPROCESSING()) == 0) {
                return(JR.concat(JR.str(JR.concat("Order ", JR.str(this$id))), " has been cancelled.<br/>"))
            } else if (JR.compareTo(status, OrderHistoryData.jstatic_PARTIALLYSHIPPED()) == 0) {
                return(JR.concat(JR.str(JR.concat("Order ", JR.str(this$id))), " Partially Shipped. You can cancel unshipped items, but not the whole order.<br/>"))
            } else if (JR.compareTo(status, OrderHistoryData.jstatic_PROCESSING()) == 0) {
                orderHistoryEntityInterface <- OrderHistoryEntityFactory.jm_getInstance_0()
                JR.send(orderHistoryEntityInterface, "jm_setStatus_2", this$id, this$newStatus)
                return(JR.concat(JR.str(JR.concat("Order ", JR.str(this$id))), " has been cancelled.<br/>"))
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGS"))) {
                JR.send(this$logUtil, "jm_putF_3", success, this, "setOrderStatus()")
            }
            return("Error Setting Order Status")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to set order status"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLTAGSERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "setOrderStatus()", e)
            }
            return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(error), "<br/>")), "Exception: ")), JR.str(e))), "<br/>"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderHistoryHelper.jclass, "jm_setOrderStatus_0", OrderHistoryHelper.jvm_setOrderStatus_0)



