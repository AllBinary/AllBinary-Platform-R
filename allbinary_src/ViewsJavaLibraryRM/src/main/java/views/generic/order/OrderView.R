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
# package views.generic.order

OrderView.jclass <- JR.newClass("OrderView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, request = NULL, order = NULL, orderHistory = NULL, basketReview = NULL), FALSE)
OrderView.jclinitDone <- FALSE
OrderView.jclinit <- function() {
    if (!OrderView.jclinitDone) {
        OrderView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrderView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        OrderView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
        JR.send(this, "jm_getFormData_0")
    invisible(this)
}
OrderView.jnew_1 <- function(jp1) { this <- JR.newObject(OrderView.jclass); OrderView.jinit_1(this, jp1); this }

OrderView.jvm_getFormData_0 <- function(this) {
        id <- JR.send(this$request, "jm_getParameter_1", OrderData.jstatic_ID())
        if (is.null(id)) {
            id <- JR.send(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getOrder_0"), "jm_getId_0")
        }
        this$order <- Order.jnew_1(Basket.jnew_0())
        JR.send(this$order, "jm_setId_1", id)
}
JR.defineMethod(OrderView.jclass, "jm_getFormData_0", OrderView.jvm_getFormData_0)

OrderView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            orderHistoryNode <- JR.send(this$orderHistory, "jm_toXmlNode_1", document)
            node <- JR.send(document, "jm_createElement_1", JR.send(this$orderHistory, "jm_getPaymentMethod_0"))
            JR.send(orderHistoryNode, "jm_appendChild_1", JR.send(this$basketReview, "jm_toXmlNode_1", document))
            JR.send(node, "jm_appendChild_1", orderHistoryNode)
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
JR.defineMethod(OrderView.jclass, "jm_toXmlNode_1", OrderView.jvm_toXmlNode_1)

OrderView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(OrderView.jclass, "jm_addDomNodeInterfaces_0", OrderView.jvm_addDomNodeInterfaces_0)

OrderView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(OrderView.jclass, this, "jm_view_0"))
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
JR.defineMethod(OrderView.jclass, "jm_view_0", OrderView.jvm_view_0)



