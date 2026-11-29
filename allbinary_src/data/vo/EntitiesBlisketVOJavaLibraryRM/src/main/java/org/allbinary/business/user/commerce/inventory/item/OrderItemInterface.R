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
# package org.allbinary.business.user.commerce.inventory.item

OrderItemInterface.jclass <- JR.newClass("OrderItemInterface", function() NULL, function() list(ItemInterface.jclass),
    list(), TRUE)
OrderItemInterface.jclinitDone <- FALSE
OrderItemInterface.jclinit <- function() {
    if (!OrderItemInterface.jclinitDone) {
        OrderItemInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(OrderItemInterface.jclass, "jm_setGroup_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_setTax_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_setShippingType_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_setShippingCost_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_setShippingAddress_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_setSpecial_1")
JR.declareMethod(OrderItemInterface.jclass, "jm_getGroup_0")
JR.declareMethod(OrderItemInterface.jclass, "jm_getTax_0")
JR.declareMethod(OrderItemInterface.jclass, "jm_getShippingType_0")
JR.declareMethod(OrderItemInterface.jclass, "jm_getShippingCost_0")
JR.declareMethod(OrderItemInterface.jclass, "jm_getShippingAddress_0")
JR.declareMethod(OrderItemInterface.jclass, "jm_getSpecial_0")



