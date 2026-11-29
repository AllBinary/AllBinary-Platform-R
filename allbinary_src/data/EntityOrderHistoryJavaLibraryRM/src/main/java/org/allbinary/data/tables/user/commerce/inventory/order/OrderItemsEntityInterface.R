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
# package org.allbinary.data.tables.user.commerce.inventory.order

OrderItemsEntityInterface.jclass <- JR.newClass("OrderItemsEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
OrderItemsEntityInterface.jclinitDone <- FALSE
OrderItemsEntityInterface.jclinit <- function() {
    if (!OrderItemsEntityInterface.jclinitDone) {
        OrderItemsEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(OrderItemsEntityInterface.jclass, "jm_setStatus_3")
JR.declareMethod(OrderItemsEntityInterface.jclass, "jm_isEverythingShipped_1")
JR.declareMethod(OrderItemsEntityInterface.jclass, "jm_getBasketReview_1")
JR.declareMethod(OrderItemsEntityInterface.jclass, "jm_insert_2")
JR.declareMethod(OrderItemsEntityInterface.jclass, "jm_insert_1")



