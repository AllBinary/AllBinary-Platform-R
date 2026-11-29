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
# package views.generic.basket

BasketView.jclass <- JR.newClass("BasketView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, request = NULL), FALSE)
BasketView.jclinitDone <- FALSE
BasketView.jclinit <- function() {
    if (!BasketView.jclinitDone) {
        BasketView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasketView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BasketView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        BasketView.jfields(this)
        this$request <- JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0")
    invisible(this)
}
BasketView.jnew_1 <- function(jp1) { this <- JR.newObject(BasketView.jclass); BasketView.jinit_1(this, jp1); this }

BasketView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            inventoryEntity <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
            basketInterface <- JR.send(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getOrder_0"), "jm_getBasket_0")
            basketNode <- JR.send(document, "jm_createElement_1", BasketData.jstatic_BASKET())
            itemsAndNumberInBasket <- JR.send(basketInterface, "jm_getItems_0")
            numberOfResults <- 1
            items <- JR.send(itemsAndNumberInBasket, "jm_keySet_0")
            productArray <- JR.send(items, "jm_toArray_0")
            size <- JR.alength(productArray)
            {
                index <- 0
                while (index < size) {
                product <- JR.newString(JR.aget(productArray, index))
                itemInterface <- JR.send(inventoryEntity, "jm_getItem_1", product)
                if (!is.null(itemInterface)) {
                    basicItemView <- BasicItemView.jnew_2(itemInterface, BasicArrayListD.jnew_0())
                    node <- JR.send(basicItemView, "jm_toXmlNode_1", document)
                    numberInBasket <- JR.toString(JR.send(basketInterface, "jm_getNumberOf_1", product))
                    JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, BasketData.jstatic_ITEMTOTALINBASKET(), numberInBasket))
                    itemPrice <- JR.send(itemInterface, "jm_getPrice_0")
                    itemTotal <- Money.jnew_1(itemPrice)
                    JR.send(itemTotal, "jm_multiply_1", JR.send(JR.send(basketInterface, "jm_getNumberOf_1", product), "jm_intValue_0"))
                    JR.send(node, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, BasketData.jstatic_ITEMTOTAL(), JR.toString(itemTotal)))
                    JR.send(basketNode, "jm_appendChild_1", node)
                } else {
                    JR.send(this$logUtil, "jm_putF_3", JR.concat("Product Failed: ", JR.str(product)), this, "toXmlNode")
                }
                numberOfResults <- JR.i32(numberOfResults + 1)
                    index <- JR.i32(index + 1)
                }
            }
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
JR.defineMethod(BasketView.jclass, "jm_toXmlNode_1", BasketView.jvm_toXmlNode_1)

BasketView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(BasketView.jclass, "jm_addDomNodeInterfaces_0", BasketView.jvm_addDomNodeInterfaces_0)

BasketView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(BasketView.jclass, this, "jm_view_0"))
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
JR.defineMethod(BasketView.jclass, "jm_view_0", BasketView.jvm_view_0)



