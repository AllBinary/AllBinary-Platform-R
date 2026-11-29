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
# package org.allbinary.business.user.commerce.inventory.order

OrderInterface.jclass <- JR.newClass("OrderInterface", function() NULL, function() list(),
    list(), TRUE)
OrderInterface.jclinitDone <- FALSE
OrderInterface.jclinit <- function() {
    if (!OrderInterface.jclinitDone) {
        OrderInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(OrderInterface.jclass, "jm_setShippingMethod_1")
JR.declareMethod(OrderInterface.jclass, "jm_setPaymentMethod_1")
JR.declareMethod(OrderInterface.jclass, "jm_setSpecial_1")
JR.declareMethod(OrderInterface.jclass, "jm_setStoreName_1")
JR.declareMethod(OrderInterface.jclass, "jm_setUserComments_1")
JR.declareMethod(OrderInterface.jclass, "jm_setUserCancelComments_1")
JR.declareMethod(OrderInterface.jclass, "jm_setStoreComments_1")
JR.declareMethod(OrderInterface.jclass, "jm_setStoreCancelComments_1")
JR.declareMethod(OrderInterface.jclass, "jm_getBasket_0")
JR.declareMethod(OrderInterface.jclass, "jm_getShippingMethod_0")
JR.declareMethod(OrderInterface.jclass, "jm_getPaymentMethod_0")
JR.declareMethod(OrderInterface.jclass, "jm_getSpecial_0")
JR.declareMethod(OrderInterface.jclass, "jm_getId_0")
JR.declareMethod(OrderInterface.jclass, "jm_getStoreName_0")
JR.declareMethod(OrderInterface.jclass, "jm_getUserComments_0")
JR.declareMethod(OrderInterface.jclass, "jm_getUserCancelComments_0")
JR.declareMethod(OrderInterface.jclass, "jm_getStoreComments_0")
JR.declareMethod(OrderInterface.jclass, "jm_getStoreCancelComments_0")



