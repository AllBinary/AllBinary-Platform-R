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
# package org.allbinary.logic.visual.transform.info

BasicViewData.jclass <- JR.newClass("BasicViewData", function() JObject.jclass, function() list(),
    list(GENERICDIR = NULL, USERDIR = NULL, ADDRESSDIR = NULL, BILLINGADDRESSDIR = NULL, SHIPPINGADDRESSDIR = NULL, COMMERCEDIR = NULL, INVENTORYDIR = NULL, BASKETDIR = NULL, ITEMDIR = NULL, MONEYDIR = NULL, SHIPPINGDIR = NULL, ORDERDIR = NULL, ORDEREMAILDIR = NULL, ORDERHISTORYDIR = NULL, ORDERREVIEWDIR = NULL, PAYMENTDIR = NULL, GENERATIONDIR = NULL, PRODUCTSDIR = NULL, IGNOREXMLXSL = NULL, REVIEWORDERVIEWXSL = NULL, ORDERVIEWXSL = NULL, INVENTORYXSL = NULL, BASKETXSL = NULL, CHECKOUTBASKETXSL = NULL, MINIBASKETXSL = NULL, BILLINGADDRESSCHANGEFORMXSL = NULL, BILLINGADDRESSINPUTFORMXSL = NULL, BILLINGADDRESSVIEWXSL = NULL, SHIPPINGADDRESSCHANGEFORMXSL = NULL, SHIPPINGADDRESSINPUTFORMXSL = NULL, SHIPPINGADDRESSVIEWXSL = NULL, NEWTAXADDRESSXSL = NULL, EDITTAXADDRESSXSL = NULL, SHIPPINGMETHODSXSL = NULL, ORDERCUSTOMEREMAILVIEWXSL = NULL, ORDERMANAGEREMAILVIEWXSL = NULL, EDITCUSTOMERXSL = NULL, ORDERHISTORYXSL = NULL, PAYMENTVIEWXSL = NULL, SUMMARYXSL = NULL, PAYMENTGATEWAYOPTIONSXSL = NULL, MAKEPAYMENTVIEWXSL = NULL), FALSE)
BasicViewData.jcell_instance <- NULL
BasicViewData.jclinitDone <- FALSE
BasicViewData.jclinit <- function() {
    if (!BasicViewData.jclinitDone) {
        BasicViewData.jclinitDone <<- TRUE
        BasicViewData.jcell_instance <<- BasicViewData.jnew_0()
    }
    invisible(NULL)
}
BasicViewData.jstatic_instance <- function() { BasicViewData.jclinit(); BasicViewData.jcell_instance }
BasicViewData.jsetstatic_instance <- function(jvalue) { BasicViewData.jclinit(); BasicViewData.jcell_instance <<- jvalue; invisible(jvalue) }

BasicViewData.jfields <- function(this) {
    this$GENERICDIR <- "generic/"
    this$USERDIR <- JR.concat(JR.str(this$GENERICDIR), "user/")
    this$ADDRESSDIR <- JR.concat(JR.str(this$USERDIR), "address/")
    this$BILLINGADDRESSDIR <- JR.concat(JR.str(this$ADDRESSDIR), "billing/")
    this$SHIPPINGADDRESSDIR <- JR.concat(JR.str(this$ADDRESSDIR), "shipping/")
    this$COMMERCEDIR <- JR.concat(JR.str(this$USERDIR), "commerce/")
    this$INVENTORYDIR <- JR.concat(JR.str(this$COMMERCEDIR), "inventory/")
    this$BASKETDIR <- JR.concat(JR.str(this$INVENTORYDIR), "basket/")
    this$ITEMDIR <- JR.concat(JR.str(this$INVENTORYDIR), "item/")
    this$MONEYDIR <- JR.concat(JR.str(this$COMMERCEDIR), "money/")
    this$SHIPPINGDIR <- JR.concat(JR.str(this$COMMERCEDIR), "shipping/")
    this$ORDERDIR <- JR.concat(JR.str(this$INVENTORYDIR), "order/")
    this$ORDEREMAILDIR <- JR.concat(JR.str(this$ORDERDIR), "email/")
    this$ORDERHISTORYDIR <- JR.concat(JR.str(this$ORDERDIR), "history/")
    this$ORDERREVIEWDIR <- JR.concat(JR.str(this$ORDERDIR), "review/")
    this$PAYMENTDIR <- JR.concat(JR.str(this$MONEYDIR), "payment/")
    this$GENERATIONDIR <- JR.concat(JR.str(this$GENERICDIR), "generation/")
    this$PRODUCTSDIR <- JR.concat(JR.str(this$GENERICDIR), "products/")
    this$IGNOREXMLXSL <- JR.concat(JR.str(this$GENERICDIR), "ignoreXmlView.xsl")
    this$REVIEWORDERVIEWXSL <- JR.concat(JR.str(this$ORDERREVIEWDIR), "reviewOrderView.xsl")
    this$ORDERVIEWXSL <- this$REVIEWORDERVIEWXSL
    this$INVENTORYXSL <- JR.concat(JR.str(this$INVENTORYDIR), "inventory.xsl")
    this$BASKETXSL <- JR.concat(JR.str(this$BASKETDIR), "basket.xsl")
    this$CHECKOUTBASKETXSL <- JR.concat(JR.str(this$BASKETDIR), "staticBasket.xsl")
    this$MINIBASKETXSL <- JR.concat(JR.str(this$BASKETDIR), "miniBasket.xsl")
    this$BILLINGADDRESSCHANGEFORMXSL <- JR.concat(JR.str(this$BILLINGADDRESSDIR), "billingAddressChangeForm.xsl")
    this$BILLINGADDRESSINPUTFORMXSL <- JR.concat(JR.str(this$BILLINGADDRESSDIR), "billingAddressInputForm.xsl")
    this$BILLINGADDRESSVIEWXSL <- JR.concat(JR.str(this$BILLINGADDRESSDIR), "billingAddressView.xsl")
    this$SHIPPINGADDRESSCHANGEFORMXSL <- JR.concat(JR.str(this$SHIPPINGADDRESSDIR), "shippingAddressChangeForm.xsl")
    this$SHIPPINGADDRESSINPUTFORMXSL <- JR.concat(JR.str(this$SHIPPINGADDRESSDIR), "shippingAddressInputForm.xsl")
    this$SHIPPINGADDRESSVIEWXSL <- JR.concat(JR.str(this$SHIPPINGADDRESSDIR), "shippingAddressView.xsl")
    this$NEWTAXADDRESSXSL <- JR.concat(JR.str(this$SHIPPINGADDRESSDIR), "newTaxAddressView.xsl")
    this$EDITTAXADDRESSXSL <- JR.concat(JR.str(this$SHIPPINGADDRESSDIR), "editTaxAddressView.xsl")
    this$SHIPPINGMETHODSXSL <- JR.concat(JR.str(this$SHIPPINGDIR), "shippingMethods.xsl")
    this$ORDERCUSTOMEREMAILVIEWXSL <- JR.concat(JR.str(this$ORDEREMAILDIR), "orderCustomerEmailView.xsl")
    this$ORDERMANAGEREMAILVIEWXSL <- JR.concat(JR.str(this$ORDEREMAILDIR), "orderManagerEmailView.xsl")
    this$EDITCUSTOMERXSL <- JR.concat(JR.str(this$USERDIR), "editCustomerInputForm.xsl")
    this$ORDERHISTORYXSL <- JR.concat(JR.str(this$ORDERHISTORYDIR), "orderHistory.xsl")
    this$PAYMENTVIEWXSL <- JR.concat(JR.str(this$PAYMENTDIR), "paymentView.xsl")
    this$SUMMARYXSL <- JR.concat(JR.str(this$ITEMDIR), "summary/summary.xsl")
    this$PAYMENTGATEWAYOPTIONSXSL <- JR.concat(JR.str(this$PAYMENTDIR), "paymentGatewayOptions.xsl")
    this$MAKEPAYMENTVIEWXSL <- JR.concat(JR.str(JR.concat(JR.str(this$PAYMENTDIR), "invoice/")), "makePayment.xsl")
    invisible(NULL)
}

BasicViewData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicViewData.jfields(this)
    invisible(this)
}
BasicViewData.jnew_0 <- function() { this <- JR.newObject(BasicViewData.jclass); BasicViewData.jinit_0(this); this }

BasicViewData.jm_getInstance_0 <- function() {
        return(BasicViewData.jstatic_instance())
}



