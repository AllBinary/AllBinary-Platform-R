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

OrderHistoryEntityInterface.jclass <- JR.newClass("OrderHistoryEntityInterface", function() NULL, function() list(BasicDataTableInterface.jclass),
    list(), TRUE)
OrderHistoryEntityInterface.jclinitDone <- FALSE
OrderHistoryEntityInterface.jclinit <- function() {
    if (!OrderHistoryEntityInterface.jclinitDone) {
        OrderHistoryEntityInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_insert_2")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_setStatus_2")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_setPaymentMethod_2")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_getStoreOrders_1")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_getOrders_1")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_getOrders_3")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_getOrder_1")
JR.declareMethod(OrderHistoryEntityInterface.jclass, "jm_update_2")



