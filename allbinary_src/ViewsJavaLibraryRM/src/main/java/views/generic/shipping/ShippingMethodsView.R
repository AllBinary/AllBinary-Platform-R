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
# package views.generic.shipping

ShippingMethodsView.jclass <- JR.newClass("ShippingMethodsView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, shippingMethods = NULL, storeFrontInterface = NULL), FALSE)
ShippingMethodsView.jclinitDone <- FALSE
ShippingMethodsView.jclinit <- function() {
    if (!ShippingMethodsView.jclinitDone) {
        ShippingMethodsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShippingMethodsView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ShippingMethodsView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        ShippingMethodsView.jfields(this)
        this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0"))
        this$shippingMethods <- ShippingMethods.jnew_2(this$abeClientInformation, this$storeFrontInterface)
    invisible(this)
}
ShippingMethodsView.jnew_1 <- function(jp1) { this <- JR.newObject(ShippingMethodsView.jclass); ShippingMethodsView.jinit_1(this, jp1); this }

ShippingMethodsView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            shippingMethodsNode <- JR.send(document, "jm_createElement_1", ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES())
            order <- JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getOrder_0")
            basket <- JR.send(JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getOrder_0"), "jm_getBasket_0")
            shippingAddressesEntityInterface <- JR.send(ShippingAddressesEntityFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
            streetAddress <- JR.send(shippingAddressesEntityInterface, "jm_getDefault_0")
            shippingVector <- JR.send(this$shippingMethods, "jm_get_0")
            size <- JR.send(shippingVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                shippingMethodNode <- JR.send(document, "jm_createElement_1", ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY())
                shipping <- JR.send(shippingVector, "jm_get_1", index)
                shippingView <- shipping
                JR.send(shippingMethodNode, "jm_appendChild_1", JR.send(shippingView, "jm_toXmlNode_1", document))
                shippingCost <- JR.send(shipping, "jm_getCost_1", order)
                subTotal <- JR.send(basket, "jm_getSubTotal_0")
                taxRate <- JR.send(JR.send(TaxFactory.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, this$storeFrontInterface), "jm_getTaxRate_2", streetAddress, this$storeFrontInterface)
                tax <- Money.jnew_0()
                total <- Money.jnew_0()
                JR.send(total, "jm_add_1", JR.toString(shippingCost))
                JR.send(total, "jm_add_1", JR.toString(subTotal))
                JR.send(tax, "jm_add_1", JR.toString(total))
                JR.send(tax, "jm_multiply_1", taxRate)
                JR.send(total, "jm_add_1", JR.toString(tax))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodsData.jstatic_SHIPPINGCOST(), JR.toString(shippingCost)))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodsData.jstatic_TAXRATE(), JR.toString(taxRate)))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodsData.jstatic_SUBTOTAL(), JR.toString(subTotal)))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodsData.jstatic_TAX(), JR.toString(tax)))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, ShippingMethodsData.jstatic_TOTAL(), JR.toString(total)))
                JR.send(shippingMethodNode, "jm_appendChild_1", ModDomHelper.jm_createNameValueNodes_3(document, JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.send(JR.send(this$shippingMethods, "jm_getDefault_0"), "jm_getName_0")))
                JR.send(shippingMethodsNode, "jm_appendChild_1", shippingMethodNode)
                    index <- JR.i32(index + 1)
                }
            }
            return(shippingMethodsNode)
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
JR.defineMethod(ShippingMethodsView.jclass, "jm_toXmlNode_1", ShippingMethodsView.jvm_toXmlNode_1)

ShippingMethodsView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(ShippingMethodsView.jclass, "jm_addDomNodeInterfaces_0", ShippingMethodsView.jvm_addDomNodeInterfaces_0)

ShippingMethodsView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(ShippingMethodsView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view ShippingMethods"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(ShippingMethodsView.jclass, "jm_view_0", ShippingMethodsView.jvm_view_0)



