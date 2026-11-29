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
# package views.generic.basket.mini

MiniBasketView.jclass <- JR.newClass("MiniBasketView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL), FALSE)
MiniBasketView.jclinitDone <- FALSE
MiniBasketView.jclinit <- function() {
    if (!MiniBasketView.jclinitDone) {
        MiniBasketView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MiniBasketView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

MiniBasketView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        MiniBasketView.jfields(this)
    invisible(this)
}
MiniBasketView.jnew_1 <- function(jp1) { this <- JR.newObject(MiniBasketView.jclass); MiniBasketView.jinit_1(this, jp1); this }

MiniBasketView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            basketInterface <- JR.send(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getOrder_0"), "jm_getBasket_0")
            basketNode <- JR.send(document, "jm_createElement_1", BasketData.jstatic_BASKET())
            totalNumberNode <- JR.send(document, "jm_createElement_1", SearchData.jstatic_TOTAL_NUMBER_ITEMS())
            totalNumberTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(basketInterface, "jm_getNumberOfItems_0")))
            JR.send(totalNumberNode, "jm_appendChild_1", totalNumberTextNode)
            totalWeightNode <- JR.send(document, "jm_createElement_1", BasketData.jstatic_TOTALWEIGHT())
            totalWeightTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(basketInterface, "jm_getTotalWeight_0")))
            JR.send(totalWeightNode, "jm_appendChild_1", totalWeightTextNode)
            subTotalNode <- JR.send(document, "jm_createElement_1", BasketData.jstatic_SUBTOTAL())
            subTotalTextNode <- JR.send(document, "jm_createTextNode_1", JR.toString(JR.send(basketInterface, "jm_getSubTotal_0")))
            JR.send(subTotalNode, "jm_appendChild_1", subTotalTextNode)
            JR.send(basketNode, "jm_appendChild_1", totalNumberNode)
            JR.send(basketNode, "jm_appendChild_1", totalWeightNode)
            JR.send(basketNode, "jm_appendChild_1", subTotalNode)
            return(basketNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MiniBasketView.jclass, "jm_toXmlNode_1", MiniBasketView.jvm_toXmlNode_1)

MiniBasketView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(MiniBasketView.jclass, "jm_addDomNodeInterfaces_0", MiniBasketView.jvm_addDomNodeInterfaces_0)

MiniBasketView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(MiniBasketView.jclass, this, "jm_view_0"))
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
JR.defineMethod(MiniBasketView.jclass, "jm_view_0", MiniBasketView.jvm_view_0)



