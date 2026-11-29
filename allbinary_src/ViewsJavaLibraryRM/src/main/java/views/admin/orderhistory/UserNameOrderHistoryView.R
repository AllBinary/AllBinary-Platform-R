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
# package views.admin.orderhistory

UserNameOrderHistoryView.jclass <- JR.newClass("UserNameOrderHistoryView", function() HttpStoreComponentView.jclass, function() list(ValidationComponentInterface.jclass, DomNodeInterface.jclass),
    list(logUtil = NULL, request = NULL, userName = NULL, shipped = NULL, partiallyShipped = NULL, processing = NULL, preprocessing = NULL, cancelled = NULL, ON = NULL), FALSE)
UserNameOrderHistoryView.jclinitDone <- FALSE
UserNameOrderHistoryView.jclinit <- function() {
    if (!UserNameOrderHistoryView.jclinitDone) {
        UserNameOrderHistoryView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserNameOrderHistoryView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$ON <- "on"
    invisible(NULL)
}

UserNameOrderHistoryView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        UserNameOrderHistoryView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        this$userName <- JR.send(this$request, "jm_getParameter_1", UserData.jstatic_USERNAME())
        this$preprocessing <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PREPROCESSINGNAME())
        this$shipped <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_SHIPPEDNAME())
        this$partiallyShipped <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME())
        this$processing <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_PROCESSINGNAME())
        this$cancelled <- JR.send(this$request, "jm_getParameter_1", OrderHistoryData.jstatic_CANCELLEDNAME())
    invisible(this)
}
UserNameOrderHistoryView.jnew_1 <- function(jp1) { this <- JR.newObject(UserNameOrderHistoryView.jclass); UserNameOrderHistoryView.jinit_1(this, jp1); this }

UserNameOrderHistoryView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_addDomNodeInterfaces_0", UserNameOrderHistoryView.jvm_addDomNodeInterfaces_0)

UserNameOrderHistoryView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(UserNameOrderHistoryView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_view_0", UserNameOrderHistoryView.jvm_view_0)

UserNameOrderHistoryView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            node <- JR.send(document, "jm_createElement_1", OrderData.jstatic_ORDERS())
            orderHistoryEntity <- OrderHistoryEntity.jnew_0()
            orderReviewVector <- JR.send(orderHistoryEntity, "jm_getOrders_1", this$userName)
            size <- JR.send(orderReviewVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                orderHistory <- JR.send(orderReviewVector, "jm_get_1", index)
                orderHistoryNode <- JR.send(orderHistory, "jm_toXmlNode_1", document)
                orderNode <- JR.send(document, "jm_createElement_1", JR.send(orderHistory, "jm_getPaymentMethod_0"))
                JR.send(node, "jm_appendChild_1", JR.send(orderHistory, "jm_toXmlNode_1", document))
                    index <- JR.i32(index + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", "Attempt to View a users order history", this, "view")
            }
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PREPROCESSINGNAME(), OrderHistoryData.jstatic_PREPROCESSING()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PROCESSINGNAME(), OrderHistoryData.jstatic_PROCESSING()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_CANCELLEDNAME(), OrderHistoryData.jstatic_CANCELLED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME(), OrderHistoryData.jstatic_PARTIALLYSHIPPED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, OrderHistoryData.jstatic_SHIPPEDNAME(), OrderHistoryData.jstatic_SHIPPED()))
            JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, GLOBALS2.jstatic_VIEWNAME(), GLOBALS2.jstatic_VIEW()))
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_toXmlNode_1", UserNameOrderHistoryView.jvm_toXmlNode_1)

UserNameOrderHistoryView.jvm_isValid_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
            JR.send(this$logUtil, "jm_putF_3", "Started", this, JR.get(this$commonStrings, "IS_VALID"))
        }
        if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", this$userName), TRUE)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_isValid_0", UserNameOrderHistoryView.jvm_isValid_0)

UserNameOrderHistoryView.jvm_toValidationInfoDoc_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_toValidationInfoDoc_0", UserNameOrderHistoryView.jvm_toValidationInfoDoc_0)

UserNameOrderHistoryView.jvm_toValidationInfoNode_1 <- function(this, document) {
        return(NULL)
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_toValidationInfoNode_1", UserNameOrderHistoryView.jvm_toValidationInfoNode_1)

UserNameOrderHistoryView.jvm_validationInfo_0 <- function(this) {
        if (is.null(this$userName)) {
            return("No User Name Specified<br />")
        }
        if (JR.same(JR.send(UserName.jm_getInstance_0(), "jm_isValid_1", this$userName), FALSE)) {
            return("Invalid User Name<br />")
        }
        return("Unknown Error<br />")
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_validationInfo_0", UserNameOrderHistoryView.jvm_validationInfo_0)

UserNameOrderHistoryView.jvm_getTransformInfoInterface_0 <- function(this) {
        return(JR.sendSuper(UserNameOrderHistoryView.jclass, this, "jm_getTransformInfoInterface_0"))
}
JR.defineMethod(UserNameOrderHistoryView.jclass, "jm_getTransformInfoInterface_0", UserNameOrderHistoryView.jvm_getTransformInfoInterface_0)



