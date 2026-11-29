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
# package admin.taghelpers

OrderItemsRequestHelperFactory.jclass <- JR.newClass("OrderItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
OrderItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
OrderItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
OrderItemsRequestHelperFactory.jclinitDone <- FALSE
OrderItemsRequestHelperFactory.jclinit <- function() {
    if (!OrderItemsRequestHelperFactory.jclinitDone) {
        OrderItemsRequestHelperFactory.jclinitDone <<- TRUE
        OrderItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.OrderItemsRequestHelper"
        OrderItemsRequestHelperFactory.jcell_FACTORYNAME <<- "OrderItemsRequestHelperFactory"
    }
    invisible(NULL)
}
OrderItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { OrderItemsRequestHelperFactory.jclinit(); OrderItemsRequestHelperFactory.jcell_CLASSNAME }
OrderItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { OrderItemsRequestHelperFactory.jclinit(); OrderItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
OrderItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { OrderItemsRequestHelperFactory.jclinit(); OrderItemsRequestHelperFactory.jcell_FACTORYNAME }
OrderItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { OrderItemsRequestHelperFactory.jclinit(); OrderItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

OrderItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
OrderItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(OrderItemsRequestHelperFactory.jclass); OrderItemsRequestHelperFactory.jinit_0(this); this }

OrderItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(OrderItemsRequestHelperFactory.jstatic_FACTORYNAME(), OrderItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(OrderItemsRequestHelperFactory.jclass, "jm_getInstance_2", OrderItemsRequestHelperFactory.jvm_getInstance_2)



