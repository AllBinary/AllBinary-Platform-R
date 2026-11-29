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

OrderProcessorUtil.jclass <- JR.newClass("OrderProcessorUtil", function() JObject.jclass, function() list(),
    list(ORDER_PROCESSED = NULL), FALSE)
OrderProcessorUtil.jcell_instance <- NULL
OrderProcessorUtil.jclinitDone <- FALSE
OrderProcessorUtil.jclinit <- function() {
    if (!OrderProcessorUtil.jclinitDone) {
        OrderProcessorUtil.jclinitDone <<- TRUE
        OrderProcessorUtil.jcell_instance <<- OrderProcessorUtil.jnew_0()
    }
    invisible(NULL)
}
OrderProcessorUtil.jstatic_instance <- function() { OrderProcessorUtil.jclinit(); OrderProcessorUtil.jcell_instance }
OrderProcessorUtil.jsetstatic_instance <- function(jvalue) { OrderProcessorUtil.jclinit(); OrderProcessorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

OrderProcessorUtil.jfields <- function(this) {
    this$ORDER_PROCESSED <- "Order Processed"
    invisible(NULL)
}
OrderProcessorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderProcessorUtil.jfields(this)
    invisible(this)
}
OrderProcessorUtil.jnew_0 <- function() { this <- JR.newObject(OrderProcessorUtil.jclass); OrderProcessorUtil.jinit_0(this); this }

OrderProcessorUtil.jm_getInstance_0 <- function() {
        return(OrderProcessorUtil.jstatic_instance())
}

OrderProcessorUtil.jvm_process_2 <- function(this, userName, order) {
        orderItems <- OrderItemsEntity.jnew_0()
        orderHistory <- OrderHistoryEntity.jnew_0()
        JR.send(order, "jm_setId_1", JR.send(OrderIdGenerator.jnew_0(), "jm_getNext_0"))
        JR.send(orderItems, "jm_insert_2", userName, order)
        JR.send(orderHistory, "jm_insert_2", userName, order)
        return(this$ORDER_PROCESSED)
}
JR.defineMethod(OrderProcessorUtil.jclass, "jm_process_2", OrderProcessorUtil.jvm_process_2)



